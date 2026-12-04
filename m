Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388193;
	b=pQm0zVTIypMu0Jnlh0VIdjeEAp9oUhoRO9TVU3JTPEsn6kADcifSLmT13WfVgYkexKPd
	 y8J1fa1d96+sWc95YgDwFbXBl+SLFjPeydSBKVTS5psE2Bg/5R/PvCjLdFHO/8aZ9i/Hx
	 NO16qKJpK3bvrIUJDvfNVJqMO3LHKn6rQaUzSVMsyURSOyficELt0/Kj82z+PdYYB7SHB
	 fjHTpntv4GorIAaHDUzBNMp6Hp4fq0SQlLTyX+sz7NeNusqQiG6h/fzeC/JYX5bZ+C911
	 uut4jjlycl26BfvfEsEXM48BPe8XhXDIyjdNYTXg/VGHiIuBUHOjlOLdEzU6WNjMtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XZnvxwBYeydO3KEJcdT5fgPkSy8+ZFVTmmgKFTagZcg=;
	b=x/2TLuCf3++wBGywUldJb6GbHPoGOfFTWTtX4XpAeFhsTPQWpo3XuENCbMtcekXH07mC
	 MPAmsK/osh/TLppkoHn5JQ2dkxsPXsBdxdv2j4CiTAIfM7x8fH3V7Bt+otE+HkiRGcDEW
	 hv2NO/iKQqKpjWI0L0VMZRl5fKjMIyg1DQt9uDfuu8WJ6l/1G+JCQbh7Z/faSEgmx902a
	 brs2qqF5U9S4HjZjg0QIRik06ivOxe8oVX0d027HjAcVzVG+uLvFa81EXarpdv1M0/TWd
	 cb1LURNsUW5ZDNE6yBpI+2UjRu/M2Ih14V7xMiSZSnI4cvGaZC3DD0kUjqOI+4ob9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KyyUM8f0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0525606A335;
	Fri,  4 Dec 2026 12:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KyyUM8f0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8CD1F00933;
	Fri,  4 Dec 2026 12:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388192;
	bh=XZnvxwBYeydO3KEJcdT5fgPkSy8+ZFVTmmgKFTagZcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KyyUM8f0U+z8UdW25WsGqUzOAkgbOsqP3kaSXDWBPjCVhhz0/GSmm/lm56fDX48tN
	 jhQkr7UOq6Cu3NIf/c+7gV5rIcAeNzDiu2x/sIw7Fjb59OHvxmIaoh/6nvXWsVyoNY
	 fFCUu9XSS15auLtT0B54ndxrLg7YSWOCqEvBD+BE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH 6.1 0519/1059] cpufreq: Cache post-resolution target frequency in __resolve_freq()
Date: Fri,  4 Dec 2026 19:00:50 +0900
Message-ID: <20261204100657.678489614@linuxfoundation.org>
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
@@ -541,8 +541,8 @@ static unsigned int __resolve_freq(struc
 
 	idx = cpufreq_frequency_table_target(policy, target_freq, min, max, relation);
 	policy->cached_resolved_idx = idx;
-	policy->cached_target_freq = target_freq;
-	return policy->freq_table[idx].frequency;
+	policy->cached_target_freq = policy->freq_table[idx].frequency;
+	return policy->cached_target_freq;
 }
 
 /**


