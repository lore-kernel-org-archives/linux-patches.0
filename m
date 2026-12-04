Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385481;
	b=svsA3eJHr62Ag4HxowRH2RLNrBL8PjXutiOSLLFCuZD2S2/+BAIaAobQPwh7edAR3LgT
	 2n7ENWDPIk2mV6i10T8HXnxhYYLgKbvMuhjaY7bK8Ha9rwrwEJbYpJ88DFtAUYQJqJZ7Z
	 Pk/OdenxAR7UGjx00EDZfZjwFhgx1YXSAxpra2gsfzbnqBgq42/UzyN9zRQ79vz+EAqEw
	 57dxRy65JUZBgDmD4IMjYgmIG8cbkGq1fsSqKNkvYcrKoRU72TXw401dmgX79f2D73Zoj
	 7l2q3NeU0ykY82iCdKw+W7E3xVcbpE4fCmdUDGbp/jlDSXsEpGuKtLDT1GYMoABuMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pz9m8Kjt5YH60QyRfoXAUMu/MA/cinNkv1bLMSQwu8w=;
	b=c82sVwTGUj4r/b3SutswfmglycoB3yqaaQPwzePdUR1qpYzHG2GBtvUqjLdhe99xJqJs
	 n25A6yTHoSK4rQ0QtsI3nYYfjSw0gfMxhxZjfhQsoIlQCnK4rnE7IBr8xdy1v3LYDi1Vx
	 Bq+ya5lo1z8wFB+9NqzFreM/igO4tX7s3LrLxBKJMSidFwzBYvr30ZRdG+m6SobbZ3Z30
	 KUCDXgzNAuZc1BpgkPaeTajYpQ6a62wkMlLtZLJpfzU/cwxm5Oj4LhEYG1KttRgbfXZZN
	 x0DlQWB+FkwjiF6prDNa8r7nGa4DbLokRATcoJEYh+HFPjPl3cVeEcWL5w+Eqva5lxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yZkK1uvv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2388E606A68D;
	Fri,  4 Dec 2026 11:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yZkK1uvv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9020F1F00A12;
	Fri,  4 Dec 2026 11:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385480;
	bh=Pz9m8Kjt5YH60QyRfoXAUMu/MA/cinNkv1bLMSQwu8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yZkK1uvvzLgkkKL8ns6lGuCJ20Wh92a9gTexFRMZnT3e4RwNNF2GRPslLPbBeNyMi
	 8o3O9csHag5Js+OTB8FhRuK9D7YXM5W2ks/LAG9nh4vXPlEvdXedApxNnYWFEhZWhQ
	 rKeBsXtCcwmG5bINI7XPqH0ff0m5OcXSbH4iGScE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH 6.6 0545/1167] cpufreq: Cache post-resolution target frequency in __resolve_freq()
Date: Fri,  4 Dec 2026 18:59:32 +0900
Message-ID: <20261204100716.252728947@linuxfoundation.org>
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

commit 166207cac45191637c47a457a5c16ca6b6773a16 upstream.

get_next_freq() in the schedutil governor returns the resolved
frequency from cpufreq_driver_resolve_freq(), and that resolved value
is then passed to cpufreq_driver_fast_switch().  The only reader of
cached_target_freq, acpi_cpufreq_fast_switch(), compares it with the
post-resolution target frequency, but it holds the pre-resolution
clamped frequency, so any request that falls between table entries
misses the cache and falls back to a table scan.

Address this by making __resolve_freq() store the post-resolution
frequency in cached_target_freq.

Fixes: e3c062360870 ("cpufreq: add cpufreq_driver_resolve_freq()")
Cc: All applicable <stable@vger.kernel.org>
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Tested-by: Christian Loehle <christian.loehle@arm.com>
Link: https://patch.msgid.link/14161745.uLZWGnKmhe@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/cpufreq.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -548,8 +548,8 @@ static unsigned int __resolve_freq(struc
 
 	idx = cpufreq_frequency_table_target(policy, target_freq, min, max, relation);
 	policy->cached_resolved_idx = idx;
-	policy->cached_target_freq = target_freq;
-	return policy->freq_table[idx].frequency;
+	policy->cached_target_freq = policy->freq_table[idx].frequency;
+	return policy->cached_target_freq;
 }
 
 /**


