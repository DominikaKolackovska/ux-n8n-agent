insert into ux_issues (product, screen, symptom, root_cause, recommendation, metric)
values
(
  'E-commerce',
  'Checkout - Delivery',
  'Users drop off before selecting delivery',
  'Delivery price hidden until address is filled',
  'Show delivery price upfront and add inline explanation',
  'Checkout completion rate'
),
(
  'E-commerce',
  'Checkout - Payment',
  'Users hesitate on payment step',
  'No progress indicator and vague CTA',
  'Add progress bar and clarify CTA label',
  'Step-to-step conversion'
),
(
  'Mobile App',
  'Onboarding',
  'Users abandon onboarding',
  'Too many steps without clear value',
  'Reduce steps and explain value upfront',
  'Onboarding completion rate'
);
