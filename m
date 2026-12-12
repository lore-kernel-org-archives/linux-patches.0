Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046392;
	b=ciZqyu96WGnLA0DixEAwyMIn3D899G1eVzNZOKgQfXARIuOI3fS+Qeul/rg5dx2dMMTK
	 14VARlUpROABAw0966IykvfeiPNoYeF1FkkiA/tqJRK/MAwHCNU8ssJVCTpivywrZUUJa
	 atvnPl6paY7lfQ3CBtJe6O6tMZbA2Addkcy2YPowXWzNcqSzJp8YMiuX+r2/LD/EQkrRY
	 1Gqoj9mdO3t7wkPSa272fk6btodBdMDH6RkAXoE6g1LMHzAUOsA8GSgXONvNpLfsAgErO
	 mjFNtG+U7zvWm/mY7zTrASG3LGoYf9rt0twifJnYjvwaY3y6SpZVgS8YtsRIeY2+4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046392;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jJIHl10zJabxM4qsTgNj0Mv5t2OVS+g0mhlwOTj6hyY=;
	b=s4aoEJkQSfUHfqiYmlX94PbaVachACKelQuOxzKYfAOmLrnYtaVEyr2YqzVZQQrRpZOT
	 c3uhA6+1bvR3t6kPLJV80SkHmHeigDI0OA6lIwBvFtDHOYCSXe+8FvMhFkn1j2nI3kmAg
	 /cct+KPwbv1WwHWrJHxNowxm2sFiHNauvn92j8iWB52n/8IkVcbUoQ1jpLgt7KFjKP8xF
	 TIOPGWXrxsoZFLjpxG12h4utDNoslRrRV8Bv7fnWkrHAwj0uVhCJ3aimHHQcKpM9bL2dY
	 XdL1WnMme8VSzXc+sVCnSomShwrdiCk5hq2Scpn/URZog0sm4GVHRZy7JufclhUJJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=g2OPhBO5;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9393F606A31D
	for <patches@lists.linux.dev>; Sat, 12 Dec 2026 03:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9393F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=g2OPhBO5
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2226340E01B5;
	Sat, 12 Dec 2026 03:33:09 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 1nmc73V34vJ6; Sat, 12 Dec 2026 03:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797046384; bh=jJIHl10zJabxM4qsTgNj0Mv5t2OVS+g0mhlwOTj6hyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=g2OPhBO5+d7VA8H0Cwf71XvLnf5C9Jg0sVTLdy+wJMyVSZwXDgyDmtqrz6MxrnwVV
	 3t+torlnGGLz4jmx98U2G/S/abjejswq+ATwLgrMvZLmzXkNb0I5RhRzBoQ4LmAwjO
	 3qVouIKXm+VIyPRm2ZCF9aR5OEIDRF8V6r1Ur1SmkrJ67bVyimf2HYg8O21wZouJDt
	 b7QFFU2C5N0Y/dW76ZIeZz0ZDlh6A+R58oh5Cw02u78uDQYfU3L1lKKb1kixfHo/Bp
	 8Xtl20A8m1OX+ng+LohdVSSbMHIdcyR9c0PUPC8aCp3Zh7zE4qfqdQ3zY/FffyYjkc
	 Qv54+/KcP7Yq+oZGQ/d8t5GnI3qVEaXI+gHiRw/Mfvo9f30DtfbxF4q7hK4Kp+h5ds
	 IAvPbBkaUgMhe7v2N+9JZK9PXaEaIvhVmmHpvZ6sjictLcemQvIYxCm+QvtaIkqkFR
	 804uElzX6dJEtTRRcKHo4q8k7NnoHb3kPOgIOPq3D/ADhaOEKp7zCKF17nW0xZOtb1
	 rxWSZhOu7iYRRRsFRWNmAXCVBoNqO56jCytg2s9pdVDsAtDpMQsutUKsjiEQssJqIw
	 FRtkK2w6Qpqfnc7H7E0HsAKl4xJ1SKe9oZ4QWd+NpRzH7akx+bVq8LFkUP8mjYZuEb
	 9VH+bGsK6dOeaImSzEvFNpUE=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 36A0740E00B8;
	Sat, 12 Dec 2026 03:32:49 +0000 (UTC)
Date: Fri, 11 Dec 2026 19:32:46 -0800
From: Borislav Petkov <bp@alien8.de>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>,
	Drew Fustini <dfustini@baylibre.com>,
	Dave Martin <Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>,
	David E Box <david.e.box@intel.com>, x86@kernel.org,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v14 04/24] x86/resctrl: Apply Intel MBM quirk from
 rdt_get_l3_mon_config()
Message-ID: <20261212033246.GJaxzAXlK2zab1slYg@fat_crate.local>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261019205031.16977-5-tony.luck@intel.com>
 <4fd631e9-e02a-4494-a331-fce056a20bc2@intel.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4fd631e9-e02a-4494-a331-fce056a20bc2@intel.com>

On Fri, Dec 11, 2026 at 09:15:07AM -0800, Reinette Chatre wrote:
> Hi Tony,
> 
> nit: Same comment as v12. To avoid narrating code the subject can be:
> 	x86/resctrl: Apply MBM quirk during feature enumeration

...

I think I got all your review comments:

---
From: Tony Luck <tony.luck@intel.com>
Date: Mon, 19 Oct 2026 13:50:11 -0700
Subject: [PATCH] x86/resctrl: Apply MBM quirk during feature enumeration

The Intel MBM correction factor quirk is applied during CPU model checks
that precede resctrl feature enumeration, using the RMID count from
cpuinfo_x86::x86_cache_max_rmid. It is the last reader of the resctrl fields
in struct cpuinfo_x86 now that monitoring feature enumeration is contained
within resctrl.

This lone reader prevents those fields from being removed, and applies
MBM specific setup before resctrl has established that MBM is supported.

Apply the quirk during monitoring feature enumeration in preparation
for removing the resctrl fields from struct cpuinfo_x86.

Keep the decision on whether the quirk is needed with the other model
specific tests to avoid scattering quirk handling.

No functional change intended.

  [ bp: Work in Reinette's review comments. ]

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Link: https://patch.msgid.link/20261019205031.16977-5-tony.luck@intel.com
---
 arch/x86/kernel/cpu/resctrl/core.c     |  2 +-
 arch/x86/kernel/cpu/resctrl/internal.h |  4 +--
 arch/x86/kernel/cpu/resctrl/monitor.c  | 40 ++++++++++++++++----------
 3 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index b4da197e8f3d..50b7c5e6f1f7 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -981,7 +981,7 @@ static __init void __check_quirks_intel(void)
 			set_rdt_options("!l3cat");
 		fallthrough;
 	case INTEL_BROADWELL_X:
-		intel_rdt_mbm_apply_quirk();
+		intel_rdt_mbm_need_quirk = true;
 		break;
 	}
 }
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index 5ddf21723be8..6594ef4f59cb 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -155,6 +155,8 @@ static inline struct rdt_hw_resource *resctrl_to_arch_res(struct rdt_resource *r
 
 extern struct rdt_hw_resource rdt_resources_all[];
 
+extern bool intel_rdt_mbm_need_quirk;
+
 void arch_mon_domain_online(struct rdt_resource *r, struct rdt_l3_mon_domain *d);
 
 /* CPUID.(EAX=10H, ECX=ResID=1).EAX */
@@ -232,8 +234,6 @@ int rdt_get_l3_mon_config(struct rdt_resource *r);
 
 bool rdt_cpu_has(int flag);
 
-void __init intel_rdt_mbm_apply_quirk(void);
-
 void rdt_domain_reconfigure_cdp(struct rdt_resource *r);
 void resctrl_arch_mbm_cntr_assign_set_one(struct rdt_resource *r);
 
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index d3841f5aedf0..b2f46aac9150 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -37,6 +37,8 @@ bool rdt_mon_capable;
  */
 unsigned int __ro_after_init rdt_l3_mon_scale;
 
+bool __initdata intel_rdt_mbm_need_quirk;
+
 #define CF(cf)	((unsigned long)(1048576 * (cf) + 0.5))
 
 static int snc_nodes_per_l3_cache = 1;
@@ -51,7 +53,7 @@ static int snc_nodes_per_l3_cache = 1;
  * 1. The threshold 0 is changed to rmid count - 1 so don't do correction
  *    for the case.
  * 2. MBM total and local correction table indexed by core counter which is
- *    equal to (x86_cache_max_rmid + 1) / 8 - 1 and is from 0 up to 27.
+ *    equal to num_rmid / 8 - 1 and is from 0 up to 27.
  * 3. The correction factor is normalized to 2^20 (1048576) so it's faster
  *    to calculate corrected value by shifting:
  *    corrected_value = (original_value * correction_factor) >> 20
@@ -421,6 +423,20 @@ static __init int snc_get_config(void)
 	return ret;
 }
 
+static __init void intel_rdt_mbm_apply_quirk(u32 num_rmid)
+{
+	unsigned int cf_index;
+
+	cf_index = num_rmid / 8 - 1;
+	if (cf_index >= ARRAY_SIZE(mbm_cf_table)) {
+		pr_info("No MBM correction factor available\n");
+		return;
+	}
+
+	mbm_cf_rmidthreshold = mbm_cf_table[cf_index].rmidthreshold;
+	mbm_cf = mbm_cf_table[cf_index].cf;
+}
+
 int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 {
 	struct rdt_hw_resource *hw_res = resctrl_to_arch_res(r);
@@ -500,25 +516,19 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 		hw_res->mbm_cntr_assign_enabled = true;
 	}
 
+	/*
+	 * This quirk only applies to Intel Skylake and Broadwell
+	 * CPUs. These do not support MSR_RMID_SNC_CONFIG. Pass the
+	 * raw number of RMIDs enumerated by CPUID(0xF,0x1).ECX.
+	 */
+	if (intel_rdt_mbm_need_quirk)
+		intel_rdt_mbm_apply_quirk(num_rmid);
+
 	r->mon_capable = true;
 
 	return 0;
 }
 
-void __init intel_rdt_mbm_apply_quirk(void)
-{
-	int cf_index;
-
-	cf_index = (boot_cpu_data.x86_cache_max_rmid + 1) / 8 - 1;
-	if (cf_index >= ARRAY_SIZE(mbm_cf_table)) {
-		pr_info("No MBM correction factor available\n");
-		return;
-	}
-
-	mbm_cf_rmidthreshold = mbm_cf_table[cf_index].rmidthreshold;
-	mbm_cf = mbm_cf_table[cf_index].cf;
-}
-
 static void resctrl_abmc_set_one_amd(void *arg)
 {
 	bool *enable = arg;
-- 
2.53.0

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
