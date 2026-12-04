Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383792;
	b=VH3syBgwJNpdbQxwLCT+PByfBORo0dMQ1Gz6/iMANsLjFL3w/mDH2ssv67apYmKAW9pp
	 bYnpir6prvUAiOJcqpQwtvY2LrUurR9mXqmfNl4sbe7pRhoMtRXeJnTuByUkhohSywm+H
	 I3+Ybpjg/NQv4Em0AAjjZ5RsWxB7Qq0PXEtlwXQoMbtCXJNCxp9rW+d49BAxoBjm2559O
	 6LMAgpSy70MJICsX21WqnQkFdn99q4QE3B7+txN3RoKkauR5T63UP+klgAbse+RhgexUB
	 fkcLXAfNfCKn0yhg/+ELCuGwX0IT526UdB6ntoyNNf/iElu2MBjIvrBZWDYhuG9UJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nx0iVkFxp04AU8ObKhSf1K6QJDrWRF0eJoX0CsMRDYw=;
	b=aNikiuY5ufU9rI3m/dWLCCVQj68N3cEGVZkecjtQvq6a9Dsq9mOpu45Vs1wMY0YC1uQN
	 Qu8yd2POVYUzY3TYf/xiTAkgko+Um/nOiKxAmDNra90xG0eczhizIU4e1hYO2Um5qzMAq
	 CJ1nYqRVDj2Ndc2kncVk9dYPJ/Pmed1K5hTundxOId0Z1bV2H8hjShu6Gf05ZkiJWlnuH
	 40KH7pwN6FntI8KItWxWfTh626SwUuwCetfZVi9RF0p1MHRD7bW2MimZVSdt9jutpez07
	 mx/gX9P7/4zRJBzJoePcEMes2dS922NgmfvSlsbYgRR5/MVpuQvMlMvsKtUPwBLZN0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zut4mpc2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96743606A333;
	Fri,  4 Dec 2026 11:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zut4mpc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC761F000C2;
	Fri,  4 Dec 2026 11:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383792;
	bh=Nx0iVkFxp04AU8ObKhSf1K6QJDrWRF0eJoX0CsMRDYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zut4mpc2EOZj/urdVBTO8k0ZaeZNRnYi7KaRhr/DA2/cezUEZtAz50oAofJWIhBIG
	 s+9fkJ0//aKATl9NnREZYi9lER5w5ZKdl1GH0t/D2riB6pyvYnIsTFdaYtRDhWixHA
	 ifn0UlSacDEutvpWK8YhHIPgyfodrkazhVYrMGbY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sumit Gupta <sumitg@nvidia.com>,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.12 367/555] cpufreq: CPPC: Set CPPC Enable register in cpu_init()
Date: Fri,  4 Dec 2026 19:06:50 +0900
Message-ID: <20261204100623.951818990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -670,7 +670,17 @@ static int cppc_cpufreq_cpu_init(struct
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
@@ -698,6 +708,8 @@ static int cppc_cpufreq_cpu_init(struct
 	return 0;
 
 out:
+	cppc_set_enable(cpu, false);
+out_put:
 	cppc_cpufreq_put_cpu_data(policy);
 	return ret;
 }


