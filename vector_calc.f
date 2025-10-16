! Fortran subroutine to calculate the dot product of two vectors
      subroutine vector_dot_product(vec1, vec2, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of the vectors
      real, intent(in) :: vec1(n), vec2(n)       ! Input vectors
      
      ! Output parameter
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate dot product
      do i = 1, n
         sum = sum + vec1(i) * vec2(i)
      end do
      
      ! Assign result
      result = sum
      
      end subroutine vector_dot_product