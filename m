Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389605;
	b=PpwOCXZl8vOgBl1aHWsGshiKgbZR++4YF7Q9ex+I/7JCfiTK6vDVj5f5Fyb0fAg6P90q
	 g+ZP8GAuLALOBAx5C/OYLeGbx56JfrMXTEoMf/JBgDewWomeZgJ+WOzvaYF0l5+cLZc9Z
	 JnNCOYGjLQOqOEWDbbCs8QYIPvpRiND26pgyoVvYgs2gvtUL6yCbXe0lqh9KVktDM1/NK
	 jXLW8HE2Hbf9jaOBYp4fKIbownMl2o6IS+eQMiTlqJPMuxCla8+7BOsT6xCvdhFn5llWs
	 qTjH47GTmdqWVUIJOf6OCxuz7hrbbH1XIbTODF//h7X0liWJeAbNHFH1h92tZyTiWIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y3NEFqDPgzYh+9vIhgvTdUVVaIrjEg1ufCmKHcqkgLE=;
	b=hwJrg8dJwCW4K5Ol+qjWewqriVdITJ5gvwPMnEhMpaYMOGFsQWb5sYHGpgwBvjCP7y4j
	 Z/5ijoF6qCxgFyX49Ni3vGKYfmH5zD2rHvIIluda9DO7XeuDHnxIS+jX6O9tphcAiGApK
	 Z6HkoRgkU/c/9LTRpJpLm4j6GVI2sIFF9J/TlObgE6ZD/4e0lMzECBNmLnc7ZYm5Tollw
	 tn6VvXPx8VIh7ymj6SECtsvnctv70+1+VCz19MgYmvQ+Zg5OOTNHXpxf2q2xPdG6zbntd
	 T4IaVIBWGMBdV+fCYWOxHYmbUEn4Po8k7mG1Pcqp6E3NzjlGv1olVf84q9Ik5WaBBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwuPCCWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B001B606A334;
	Fri,  4 Dec 2026 13:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwuPCCWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF081F000C2;
	Fri,  4 Dec 2026 13:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389605;
	bh=Y3NEFqDPgzYh+9vIhgvTdUVVaIrjEg1ufCmKHcqkgLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DwuPCCWsVTBUK9/k22YCiHRbDl+h3YLsfWb055Oj70wo2lpkO4f8Bbe2K5rQWC7IU
	 6g7YDhFgq+/7T2PxYXnC+W2244W3ktrgLXeDQzcRWSc0WC3P3Z8fTSkKiUZS6JVcLS
	 djh5Zr9scZeYgAc1uHKvLhw5FAqt49eJF+8JAoa0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.1 1056/1059] cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()
Date: Fri,  4 Dec 2026 19:09:47 +0900
Message-ID: <20261204100711.310677538@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

commit 569e1eb36b033f42a9c363ffe4bfbf50bdadae51 upstream.

Commit eee2a44e4e2b ("cpufreq: Improve suspend-resume synchronization")
caused lockdep to complain about a possible circular locking dependency
because intel_pstate_resume() is now called under cpus_read_lock, and it
calls set_power_ctl_ee_state() that acquires intel_pstate_driver_lock
which can be held around CPU hotplug locking.

Fortunately, this cannot lead to a real deadlock because
intel_pstate_resume() does not run in parallel with the other holders
of intel_pstate_driver_lock, but in fact set_power_ctl_ee_state() need
not use that particular lock either.  Moreover, the original purpose of
that lock is different, so using it in set_power_ctl_ee_state() is
questionable.

Accordingly, introduce a dedicated mutex for protecting MSR_IA32_POWER_CTL
updates and power_ctl_ee_state accesses and make set_power_ctl_ee_state()
use it instead of intel_pstate_driver_lock.  Also take it directly in
intel_pstate_resume() around the EE state restore.

Fixes: eee2a44e4e2b ("cpufreq: Improve suspend-resume synchronization")
Reported-by: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Closes: https://lore.kernel.org/linux-pm/efcb1647-46fd-442a-bbda-283560d9df53@intel.com/
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Link: https://patch.msgid.link/2862244.mvXUDI8C0e@rafael.j.wysocki
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/intel_pstate.c |   26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -1043,13 +1043,15 @@ static void intel_pstate_hwp_offline(str
 #define POWER_CTL_EE_ENABLE	1
 #define POWER_CTL_EE_DISABLE	2
 
+static DEFINE_MUTEX(power_ctl_update_lock);
 static int power_ctl_ee_state;
 
-static void set_power_ctl_ee_state(bool input)
+static void __set_power_ctl_ee_state(bool input)
 {
 	u64 power_ctl;
 
-	mutex_lock(&intel_pstate_driver_lock);
+	lockdep_assert_held(&power_ctl_update_lock);
+
 	rdmsrl(MSR_IA32_POWER_CTL, power_ctl);
 	if (input) {
 		power_ctl &= ~BIT(MSR_IA32_POWER_CTL_BIT_EE);
@@ -1059,7 +1061,13 @@ static void set_power_ctl_ee_state(bool
 		power_ctl_ee_state = POWER_CTL_EE_DISABLE;
 	}
 	wrmsrl(MSR_IA32_POWER_CTL, power_ctl);
-	mutex_unlock(&intel_pstate_driver_lock);
+}
+
+static void set_power_ctl_ee_state(bool input)
+{
+	guard(mutex)(&power_ctl_update_lock);
+
+	__set_power_ctl_ee_state(input);
 }
 
 static void intel_pstate_hwp_enable(struct cpudata *cpudata);
@@ -1090,11 +1098,13 @@ static int intel_pstate_resume(struct cp
 
 	pr_debug("CPU %d resuming\n", cpu->cpu);
 
-	/* Only restore if the system default is changed */
-	if (power_ctl_ee_state == POWER_CTL_EE_ENABLE)
-		set_power_ctl_ee_state(true);
-	else if (power_ctl_ee_state == POWER_CTL_EE_DISABLE)
-		set_power_ctl_ee_state(false);
+	scoped_guard(mutex, &power_ctl_update_lock) {
+		/* Only restore if the system default has changed */
+		if (power_ctl_ee_state == POWER_CTL_EE_ENABLE)
+			__set_power_ctl_ee_state(true);
+		else if (power_ctl_ee_state == POWER_CTL_EE_DISABLE)
+			__set_power_ctl_ee_state(false);
+	}
 
 	if (cpu->suspended && hwp_active) {
 		mutex_lock(&intel_pstate_limits_lock);


