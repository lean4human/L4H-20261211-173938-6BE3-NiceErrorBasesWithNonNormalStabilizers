-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, logicalOps, stabilizers, IsPEM, IsProjRep,
    ProjFaithful, IrredProj,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.claim,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.logicalOps,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.stabilizers,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.IsPEM,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.IsProjRep,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.ProjFaithful,
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.IrredProj] using
    D5.S3.Quantum.Information.NiceErrorBasisNonNormalStabilizer.result
