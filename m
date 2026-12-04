Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386916;
	b=uco1DfyI2wzVDQZOaHN+NsjxdzO0lw2bLUdr+DxsnLbMQzLEA2qkKpBTKrBRBPhOzVnR
	 ck9ZNM/AdYYBm4W73HHY4VK5BRTc/hY8OIsR6jrTP7xmNjQ0E/H3bNwDawc7Gi+QStxu/
	 +CbGESkVoM6fRTY7jH5NUb8TyUQ/ou9oWex5anstVwFFo1Co1vkFUBH1NzaifZwE/MAcz
	 icr6+4uZkJRp4Zl6ZieDBF5P+xHAwLYkrXdgLfReX/+2w9zgZf1SnfpZJgzXiuiX1xXKY
	 UWKIv9ZrLS/KV9bCj9GMtMn3ISc2CwrWxkDGNZJSkgMTmyjc3aDajcv30AS/tOSVdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tZbcDYA1l3mqQ4CAjslJkDMM0T9QSCp2mRr/uqAnZoQ=;
	b=n2fL3yiQiO6dBApEzp7tEFNQAkKIwoVYj5GesGi1tvc8Zr3FryJDHxd+nolZRc+yrVee
	 AOgzu0MQgB5SJPsgQ69cVqZHKqikj7onmQETHb6hFVnXA38M5CCHzFilFjeWj+k9GlSd0
	 gthL9gsOj6jNnznm99c5hvWqL0GVeUzj/flRaDJdI7wuBGx/froaF3RV2EwPRjB5D7OdI
	 t/UlK2ZxYne6aSFuVY+A4VVCEXdNQh0h0snmEV3DkdDMF0uslg9tX6TjWQz5LjFE92kVA
	 /26xT+g7INAgVOKpdEJxYyg9FE9V3F/w/bzTVioI8j6SgxXpI4xcK1CIT1ACj9/+nNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mOYlW2h2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1FC606A322;
	Fri,  4 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mOYlW2h2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B7CC1F00897;
	Fri,  4 Dec 2026 12:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386915;
	bh=tZbcDYA1l3mqQ4CAjslJkDMM0T9QSCp2mRr/uqAnZoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mOYlW2h27NAeyv7/SyiYMx2RlOrShR/ALbTxRobpzFCEVWRS1mwqQYnzJQsriU2we
	 UkefMnlRq1ejIKuF0zaTyvwPppYPxx1GhJiUe1QgEUN6kxpkgbyF5TfH1aJVj7+96W
	 wAyJrKIhhyiNDaABR9vOlGTzCIps7n0QYrV+JjHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 1167/1167] cpufreq: intel_pstate: Use dedicated lock in set_power_ctl_ee_state()
Date: Fri,  4 Dec 2026 19:09:54 +0900
Message-ID: <20261204100732.585598291@linuxfoundation.org>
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
@@ -1076,13 +1076,15 @@ static void intel_pstate_hwp_offline(str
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
@@ -1092,7 +1094,13 @@ static void set_power_ctl_ee_state(bool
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
@@ -1123,11 +1131,13 @@ static int intel_pstate_resume(struct cp
 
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


