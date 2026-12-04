Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388189;
	b=RQmdaXa6yoVQ8qq1agh4B4P+Ux7X0OEyyry4DHJ6U+voleJt4JUJGQw7xjNx3V8CFFKg
	 9wVq07hLB94H4XDj7INrpAKU1S8rmjUNrJ4sasBw05necZO07k2rgsjXg4Y6Oqn05ZN/K
	 NfXrrQ771kGP93BD8ePnbdX7lGxjfuBCcnq7sPBgkr6r3E8ZH9UT7OCcEhmgqb9rv1yuP
	 yJ38o9CFYXl8eU+oLfbaImSBqmsmk+r+7telqs+bW1AFQBmGRyETaWA4o1rlU0BK/Y3lF
	 egvo7foCEE8LcchC578nMd6QkpipZtBsD8S3oPsRNkfp5GcXtNX4qkVByuTGVYU7Wuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DNP44MAGToNmLXWe9aP/QOU0GrNtM2I5Z9IE2Ugi+18=;
	b=SoQ33sw0xQ3AOXrGvzYIgvYrQDmUJ9IqAT9sEkeEFc7EShiXHROFRClg6SON+ySssbcJ
	 YwI5Vo1VU1SKWb6J900zRw5YWSokcET+0rd7q+dapAEZU35OxTkUboTELOnWH64hwuiGg
	 4crXL+1Lmz8gaF9h0pQ/9wbCV/NJsvc4g1MXN2dFv2EF3fUfdNSP6VkB/7Jjmyczf7Wdu
	 TAPFtnBrf9GHyTR9nGAg3a7jxR7aV911Eq0wIBy+xeV96Q80z57kw5u0utiU+oOu8GYfk
	 SrHqxta3btEDJxcUVgKabhnUm16IFtlzY/odBYhXB7woqrDBLnDtNHREMwr7DNP0z1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CtQyJU/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7FA606A322;
	Fri,  4 Dec 2026 12:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CtQyJU/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B028E1F000CE;
	Fri,  4 Dec 2026 12:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388189;
	bh=DNP44MAGToNmLXWe9aP/QOU0GrNtM2I5Z9IE2Ugi+18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CtQyJU/KxmKnImQzf7zATqK9aKwW68Xk8qgYa8VWurIrvpdXohdk+3ytrk205DysX
	 7E8OInmOEBjdk3N9AjZ+hFzGyoUq5wqZpgDajnKYw87iNESbnSxHShsCKKaUHvXA1H
	 NmNuOAf+j3nk6yKrsf/Q7rIK1DXIRXTjXG9vd7YU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zak Brighton Knight <zakbrightonknight@gmail.com>,
	Doug Smythies <dsmythies@telus.net>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH 6.1 0518/1059] cpufreq: intel_pstate: Clear last written P-state value on suspend
Date: Fri,  4 Dec 2026 19:00:49 +0900
Message-ID: <20261204100657.652702302@linuxfoundation.org>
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

commit 02e77af824d5be3a94fdd885835a352f90d24c5c upstream.

Preserving cpu->pstate.current_pstate across system suspend-resume
cycles, when running in the passive mode with HWP disabled, is a mistake
because its value from before system suspend may become stale after the
subsequent system resume and in some cases it prevents MSR_IA32_PERF_CTL
from being updated properly after system resume [1].

Address this by clearing cpu->pstate.current_pstate after the governor
has been stopped during system suspend.

Fixes: 001c76f05b01 ("cpufreq: intel_pstate: Generic governors support")
Fixes: 4adcf2e5829f ("cpufreq: intel_pstate: Add ->offline and ->online callbacks")
Link: https://lore.kernel.org/linux-pm/20261027143725.3763827-1-zakbrightonknight@gmail.com/ [1]
Reported-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
Reported-by: Doug Smythies <dsmythies@telus.net>
Cc: All applicable <stable@vger.kernel.org> # 342d3a73c5db cpufreq: Force passing target frequency to driver during resume
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Tested-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Tested-by: Doug Smythies <dsmythies@telus.net>
Tested-by: Christian Loehle <christian.loehle@arm.com>
Link: https://patch.msgid.link/14150222.uLZWGnKmhe@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/intel_pstate.c |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -3024,10 +3024,11 @@ static int intel_cpufreq_cpu_exit(struct
 
 static int intel_cpufreq_suspend(struct cpufreq_policy *policy)
 {
+	struct cpudata *cpu = all_cpu_data[policy->cpu];
+
 	intel_pstate_suspend(policy);
 
 	if (hwp_active) {
-		struct cpudata *cpu = all_cpu_data[policy->cpu];
 		u64 value = READ_ONCE(cpu->hwp_req_cached);
 
 		/*
@@ -3038,6 +3039,17 @@ static int intel_cpufreq_suspend(struct
 		value &= ~HWP_DESIRED_PERF(~0L);
 		wrmsrl_on_cpu(cpu->cpu, MSR_HWP_REQUEST, value);
 		WRITE_ONCE(cpu->hwp_req_cached, value);
+	} else {
+		/*
+		 * Invalidate the cached P-state value that may be stale when
+		 * the governor is started again during resume and may prevent
+		 * MSR_IA32_PERF_CTL from being updated.
+		 *
+		 * This does not require synchronization because the core
+		 * prevents frequency updates for suspended policies from
+		 * occurring.
+		 */
+		cpu->pstate.current_pstate = 0;
 	}
 
 	return 0;


