#pragma once

#include <new>
#include <cstdint>
#include <cstring>
#include <utility>
#include <type_traits>
#include <functional>

#ifndef L3_SET_MIN_CAPACITY
	#define L3_SET_MIN_CAPACITY 8
#endif

namespace l3 {
	template<typename T, typename Hash = std::hash<T>, typename Equal = std::equal_to<T>>
	class set {
	public:
		T* data;
		uint32_t size;
		uint32_t capacity;

		set(uint32_t initCap = L3_SET_MIN_CAPACITY)
			: data(initCap ? (T*)::operator new(initCap * sizeof(T)) : nullptr),
			size(0), capacity(initCap) {
		}

		set(set&& other) noexcept
			: data(other.data), size(other.size), capacity(other.capacity) {
			other.data = nullptr;
			other.size = 0;
			other.capacity = 0;
		}

		set(const set& other)
			: data((T*)::operator new(other.capacity * sizeof(T))),
			size(0), capacity(other.capacity) {
			for (uint32_t i = 0; i < other.capacity; i++) {
				if (other.occupied(i)) {
					new (&data[i]) T(other.data[i]);
					states[i] = 1;
					size++;
				}
			}
		}

		~set() {
			clear();
			::operator delete(data, capacity * sizeof(T));
		}

		template<typename U = T>
		typename std::enable_if<std::is_copy_constructible<U>::value>::type
		insert(const T& value) {
			if (contains(value)) return;
			grow();
			insertValue(value);
		}

		void insert(T&& value) {
			if (contains(value)) return;
			grow();
			insertValue(std::move(value));
		}

		template<typename... Args>
		T* emplace(Args&&... args) {
			T value(std::forward<Args>(args)...);
			if (T* existing = find(value))
				return existing;

			grow();
			return insertValue(std::move(value));
		}

		bool erase(const T& value) {
			uint32_t index = findIndex(value);
			if (index == capacity) return false;

			data[index].~T();
			states[index] = 2;
			size--;
			return true;
		}

		void clear() {
			for (uint32_t i = 0; i < capacity; i++) {
				if (occupied(i)) {
					data[i].~T();
					states[i] = 0;
				}
			}
			size = 0;
		}

		bool empty() const {
			return size == 0;
		}

		bool contains(const T& value) const {
			return find(value) != nullptr;
		}

		T* find(const T& value) {
			uint32_t index = findIndex(value);
			return index == capacity ? nullptr : &data[index];
		}

		const T* find(const T& value) const {
			uint32_t index = findIndex(value);
			return index == capacity ? nullptr : &data[index];
		}

		T* begin() { return data; }
		T* end() { return data + capacity; }

		const T* begin() const { return data; }
		const T* end() const { return data + capacity; }

		set& operator=(set&& other) noexcept {
			if (this != &other) {
				clear();
				::operator delete(data, capacity * sizeof(T));

				data = other.data;
				states = std::move(other.states);
				size = other.size;
				capacity = other.capacity;

				other.data = nullptr;
				other.size = 0;
				other.capacity = 0;
			}
			return *this;
		}

		set& operator=(const set& other) {
			if (this != &other) {
				clear();

				if (capacity < other.capacity) {
					::operator delete(data, capacity * sizeof(T));
					data = (T*)::operator new(other.capacity * sizeof(T));
					capacity = other.capacity;
				}

				for (uint32_t i = 0; i < other.capacity; i++) {
					if (other.occupied(i))
						insert(other.data[i]);
				}
			}
			return *this;
		}

		void reserve(uint32_t extra) {
			uint64_t needed = (uint64_t)size + extra;
			uint32_t nc = capacity ? capacity : L3_SET_MIN_CAPACITY;

			while ((uint64_t)nc * 7 / 10 < needed)
				nc *= 2;

			if (nc > capacity)
				_realloc(nc);
		}

	private:
		uint8_t* states = nullptr;
		Hash hash;
		Equal equal;

		bool occupied(uint32_t i) const {
			return states && states[i] == 1;
		}

		uint32_t findIndex(const T& value) const {
			if (!capacity) return 0;

			uint32_t index = (uint32_t)(hash(value) % capacity);

			for (uint32_t i = 0; i < capacity; i++) {
				uint32_t current = (index + i) % capacity;

				if (states[current] == 0)
					return capacity;

				if (states[current] == 1 && equal(data[current], value))
					return current;
			}

			return capacity;
		}

		template<typename U>
		T* insertValue(U&& value) {
			uint32_t index = (uint32_t)(hash(value) % capacity);
			uint32_t tombstone = capacity;

			for (uint32_t i = 0; i < capacity; i++) {
				uint32_t current = (index + i) % capacity;

				if (states[current] == 2 && tombstone == capacity)
					tombstone = current;

				if (states[current] == 0) {
					if (tombstone != capacity)
						current = tombstone;

					new (&data[current]) T(std::forward<U>(value));
					states[current] = 1;
					size++;
					return &data[current];
				}
			}

			if (tombstone != capacity) {
				new (&data[tombstone]) T(std::forward<U>(value));
				states[tombstone] = 1;
				size++;
				return &data[tombstone];
			}

			return nullptr;
		}

		void _realloc(uint32_t nc) {
			T* newData = (T*)::operator new(nc * sizeof(T));
			uint8_t* newStates = new uint8_t[nc]();

			for (uint32_t i = 0; i < capacity; i++) {
				if (!occupied(i)) continue;

				uint32_t index = (uint32_t)(hash(data[i]) % nc);

				while (newStates[index] == 1)
					index = (index + 1) % nc;

				new (&newData[index]) T(std::move(data[i]));
				newStates[index] = 1;
				data[i].~T();
			}

			::operator delete(data, capacity * sizeof(T));
			delete[] states;

			data = newData;
			states = newStates;
			capacity = nc;
		}

		void grow() {
			if ((uint64_t)(size + 1) * 10 <= (uint64_t)capacity * 7)
				return;

			uint32_t nc = capacity ? capacity * 2 : L3_SET_MIN_CAPACITY;
			_realloc(nc);
		}
	};
}
