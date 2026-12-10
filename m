Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915015;
	b=aY6aFuG/GX2L+DKaSbTgNOocMouCu1xlrd4urRdPnOU6O2er8QbrCpkI1Wt1ivr+Ixlv
	 3bPXXRt2mIKHmcK7NmY7G70jtDd5PzEcAHvDCDEpX5S2mX7E0GAWKMRcbkxRsMczAVAkZ
	 08q/peaCeBr9LoiMengyV66OmLfI9xea7BGJTUeUHbAZWKBO6TPMs4dE3+q/0SKPEkf/Z
	 i9Fauin9DZXrEUIgOcDHXpcdaMS8Np6ga7FExBUSQ/J1jHxmhOq9+INTWU0XXFI2hzYrr
	 XfHOvFV5M+/sWLW3MZ+bMZ4XEMBGX//9VzJCFq1eJ3DuOC8lPoy0bojz0IqElwtxUoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lfzb/juToy1u+pxS40tfD2kn4bKU5dwvZ42IU0I7MyA=;
	b=3vICCW/MvFhW6neRVA3QHVUYXzsJH6yrg7Ntv+RH6vOHFHD9DwItmDdYvrGTfVpFeP7A
	 GFwAxKpZjRqBgkRQD/iOIgvX1XymU961P5b0cX/0+6+9TkQrAxbB+xTNuwxhRVrgF75Wu
	 D0E59k56iIgBDCO3H5GUSVnq068NtsGv1SQJqGeTG0PKUgclI/Vn+h3YjyF1OQoxh6Qq+
	 p5bH1AnuyEcMnuMK1T+by0kRLuZUf4CFzVupnnSHFK9RwrKzl1mnlc0sGlVeIu96lbIUQ
	 8HCo53Up4ZxU3rzkMWRkv7avbNEMd8a3hEIhiHSxbk9SH9Y1pBG3MxrkZge50JnZivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YoGACBg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E61606A31A;
	Thu, 10 Dec 2026 15:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YoGACBg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1A01F00936;
	Thu, 10 Dec 2026 15:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915015;
	bh=lfzb/juToy1u+pxS40tfD2kn4bKU5dwvZ42IU0I7MyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YoGACBg7z2krdOHtQaD3RLBW45Ex9J3oqaeQFEWa1GrUkLjomUtC07FogA8ESej9T
	 5f00xYCnCiccMBQbsmWqzclIEFeF/PdumN5kIAzpPdOjSw24/p7CmhKzfJyNBJYTXA
	 3tuebURnkpw9Usa3RV9rmCe4cF3g3HEOsmiCHFTI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ximing Zhang <xzhangjr@gmail.com>,
	Hugo Sales <hugo@hsal.es>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 435/592] cpufreq: intel_pstate: Refresh cpuinfo.max_freq when a CPU goes online
Date: Thu, 10 Dec 2026 14:38:26 +0100
Message-ID: <20261210134043.287730559@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Hugo Sales <hugo@hsal.es>

[ Upstream commit a636989f93b4f70df0e44dd3025ba13c05266053 ]

A write to no_turbo or a change in the HWP capabilities updates
policy->cpuinfo.max_freq through intel_pstate_update_max_freq(), which
gets the policy with cpufreq_cpu_get(). That returns NULL for an offline
CPU, so its policy keeps the old value. When the CPU comes back, the
core reuses the policy and calls ->online(), and
intel_pstate_cpu_online() doesn't recompute cpuinfo.max_freq either.
Before commit 4adcf2e5829f ("cpufreq: intel_pstate: Add ->offline and
->online callbacks"), ->init() ran on every online and set it

Turning turbo on while a CPU is offline leaves that CPU at the non-turbo
maximum once it's back, while the other CPUs report the turbo frequency.
In the reverse order the CPU keeps the turbo maximum with turbo off

Set cpuinfo.max_freq at the end of intel_pstate_cpu_online(), after HWP
is enabled again, the same way __intel_pstate_update_max_freq() does.
cpufreq_online() applies the policy limits after that. Hold the CPU
hotplug lock in store_no_turbo(), so a CPU can't come online between
the no_turbo store and the update of the online CPUs

Fixes: 4adcf2e5829f ("cpufreq: intel_pstate: Add ->offline and ->online callbacks")
Reported-by: Ximing Zhang <xzhangjr@gmail.com>
Closes: https://lore.kernel.org/all/20261108071225.54656-1-xzhangjr@gmail.com/
Signed-off-by: Hugo Sales <hugo@hsal.es>
Tested-by: Ximing Zhang <xzhangjr@gmail.com>
[ rjw: Renamed the new function ]
Link: https://patch.msgid.link/20261114-intel-pstate-online-max-freq-v1-1-1bbdae2b4986@hsal.es
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
[ sashal: Reused intel_pstate_get_max_freq() and released the CPU hotplug read lock at the existing common exit in store_no_turbo(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/intel_pstate.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstate.c
index 68576e2258914..4f4bfdb00ba3f 100644
--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -1530,6 +1530,12 @@ static ssize_t store_no_turbo(struct kobject *a, struct kobj_attribute *b,
 		return -EINVAL;
 
 	mutex_lock(&intel_pstate_driver_lock);
+	/*
+	 * intel_pstate_update_limits_for_all() skips offline CPUs, and a CPU
+	 * coming online reads global.no_turbo in intel_pstate_cpu_online().
+	 * Keep CPUs from coming online until every online CPU has the new limit.
+	 */
+	cpus_read_lock();
 
 	if (!intel_pstate_driver) {
 		count = -EAGAIN;
@@ -1571,6 +1577,7 @@ static ssize_t store_no_turbo(struct kobject *a, struct kobj_attribute *b,
 	arch_set_max_freq_ratio(no_turbo);
 
 unlock_driver:
+	cpus_read_unlock();
 	mutex_unlock(&intel_pstate_driver_lock);
 
 	return count;
@@ -2952,6 +2959,8 @@ static int intel_pstate_cpu_online(struct cpufreq_policy *policy)
 {
 	struct cpudata *cpu = all_cpu_data[policy->cpu];
 
+	lockdep_assert_held_write(&policy->rwsem);
+
 	pr_debug("CPU %d going online\n", cpu->cpu);
 
 	intel_pstate_init_acpi_perf_limits(policy);
@@ -2965,8 +2974,13 @@ static int intel_pstate_cpu_online(struct cpufreq_policy *policy)
 		cpu->suspended = false;
 
 		hybrid_update_capacity(cpu);
+
+		/* HWP capabilities may have changed while the CPU was offline. */
+		intel_pstate_get_hwp_cap(cpu);
 	}
 
+	policy->cpuinfo.max_freq = intel_pstate_get_max_freq(cpu);
+
 	return 0;
 }
 
-- 
2.53.0



