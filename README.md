# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions
* Learned how to implement state machines using a binary method and a one hot method.
* Learned how to implement log of next states using K-Maps.

### Compare and contrast One Hot and Binary encodings
* One hot method requires as many d-flipflops as there are states while binary needs log2(Nstates) d-flipflops to be implemented.
* Both require different combinatorial logic.

### Which method did your team find easier, and why?
* One hot method, because the combinatorial logic is more straightforward.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
* We would use binary when we need a less complex device. We would use one hot when we don't mind the complexity as it results in making easier current state logic decisions. 

