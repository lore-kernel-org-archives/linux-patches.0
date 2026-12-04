Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386572;
	b=i94bRqSgEGwaD1WVFz/9DqjlAzR/FkXOURhQJbYtWyIt+0mdzEYQJBXTRtpPpdLIsnKA
	 sFznX/GMt9WdA5aUD+ROJJOirCBDgEoMBZ1bBdMeQPiy5Ol7bLWifQ9bdtv8WDm2GKRLt
	 HTsC6QWWFAwPIidxzfudC+tk7aAEpmCRJKXfFSH3kuEqDB8Tmfihtt0ImbomGmdQRxCt+
	 uklL2J0ZalM/VRkNuSBO/FEs7q1D0rkaihXpg22lR49HrC7oyUVHphZbbqRJ4ka5yNxye
	 6CNvxxMmHkjLUS8hGPZT1ipxkm2ko5RuLn10AJajbD0EYOQXfqElHfHkcBdBwuebTlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B8tmI5nyZGVAEvo0BayQzyfE8vrWwIDtO7AcS/uaa28=;
	b=pIQ9aaYj3z/2KCMOHH0ratZljbNjFViuSD7tbMJGpowehskwk2vuEeUvehxAcoElrQUk
	 m3DMakkLbGg+wwVWLLbpzjsWsoBsJ/bjjzC5MzGe1b3ro3W6NU7FH9/r1hqkKpLyzDaTf
	 vak04cW4wu86dSAg8E9CmZdaERRD4UMp818+AKC8NyT/zBCk19QHm3o/RUvi1A2SYbg1G
	 Nsh6eYLkYukMAgVHMGDlTcyLdV97fmsQrvXEO/UUHqIE3Uuk74CLxTQH1iMLEt3KS9191
	 4ypFh1kjeUw4U4Audug+BnKzOVcZZUYmONCiUqeZWIIwa71X0mKrTEP/dOJ8jIirh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sRIG9voc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9037D606A322;
	Fri,  4 Dec 2026 12:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sRIG9voc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E8B1F000C2;
	Fri,  4 Dec 2026 12:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386572;
	bh=B8tmI5nyZGVAEvo0BayQzyfE8vrWwIDtO7AcS/uaa28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sRIG9vocyYbO6e9potNVeitdjU/1i3sh+XlLDny4nGOqsASaAPFbq2F/7QYvmty8/
	 2bkxIqSnw1u1PE6s8wbLhRNJ73tKpTBUME/CTSeiQ3Bc1fgJz3GKnGyaKVCvtCULou
	 yvtwlK4XMj/c/IpzktChlA+xdF/MPFTMs699i8ro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sumit Gupta <sumitg@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 1019/1167] cpufreq: CPPC: Set CPPC Enable register in cpu_init()
Date: Fri,  4 Dec 2026 19:07:26 +0900
Message-ID: <20261204100728.751000790@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sumit Gupta <sumitg@nvidia.com>

commit 7cca01c39cc89f6ef39079484d26b6d99287a610 upstream.

As per ACPI 6.x s8.4.6.1.4 (CPPC Enable Register):

  "If supported by the platform, OSPM writes a one to this register
   to enable CPPC on this processor. If not implemented, OSPM assumes
   the platform always has CPPC enabled."

The driver never writes this register. CPPC therefore stays disabled
on platforms such as NVIDIA GB10 that wait for OSPM to enable it.

Call cppc_set_enable() in cppc_cpufreq_cpu_init(). Fail init if
enabling CPPC fails. If init fails after CPPC is enabled, disable it
again. The register is optional, so -EOPNOTSUPP is not an error.

Fixes: 5477fb3bd1e8 ("ACPI / CPPC: Add a CPUFreq driver for use with CPPC")
Cc: All applicable <stable@vger.kernel.org> # ab482f1bac6b "ACPI: CPPC: Refactor register value get and set ABIs"
Signed-off-by: Sumit Gupta <sumitg@nvidia.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
[ rjw: Subject tweak ]
Link: https://patch.msgid.link/20261110101246.3665797-1-sumitg@nvidia.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/cppc_cpufreq.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/cppc_cpufreq.c
+++ b/drivers/cpufreq/cppc_cpufreq.c
@@ -675,7 +675,17 @@ static int cppc_cpufreq_cpu_init(struct
 		pr_debug("Unsupported CPU co-ord type: %d\n",
 			 policy->shared_type);
 		ret = -EFAULT;
-		goto out;
+		goto out_put;
+	}
+
+	/*
+	 * Enable CPPC. The Enable register is optional - some platforms
+	 * may not support it.
+	 */
+	ret = cppc_set_enable(cpu, true);
+	if (ret && ret != -EOPNOTSUPP) {
+		pr_err("Failed to enable CPPC for CPU%u (%d)\n", cpu, ret);
+		goto out_put;
 	}
 
 	policy->fast_switch_possible = cppc_allow_fast_switch();
@@ -703,6 +713,8 @@ static int cppc_cpufreq_cpu_init(struct
 	return 0;
 
 out:
+	cppc_set_enable(cpu, false);
+out_put:
 	cppc_cpufreq_put_cpu_data(policy);
 	return ret;
 }


