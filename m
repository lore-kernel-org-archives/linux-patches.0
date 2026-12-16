Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439802;
	b=fU+Q9bppIEi/VojnN6FWqQfRTN/4UDZyA5V8TbQIvu0qni9+oQA7WLKUbv90a6mEAKHO
	 NP0kr2JGvWcWsCQQRBLF1alBvSjyYigQmRovwnI3e5nQe3j15bmHOeZLXy1Ky/YlkXDXA
	 /b36KTPnQUWcnZG70JlD33DRYUA+ohuR+Dqj6TJmk11bEJQUKk5rI3fVj87Y4BRE5rS+e
	 wW2qMT7/nfWZRT13R2pHk3n1HddPZ4zAQPVIHfnlQqJzeM414BllYvhclnu0p+uCTZ23c
	 vYzjVzfIij90ovSOWaxSx8+2XY/GyvVtthSnifdDFQOcAaMaDzn6jw3TffEel/WwZmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkvRvfCWAUyataPW+bAg3nQlFgjLVZ2pYkk0tKkyA/c=;
	b=FIbUdvCrwDuayUcZdKjTUA+tZ5KXHABPpwUBQuY3OFkTUvox4SSDSElJfaPsL7IpOng7
	 cbBiKsXnUyfERV2K3VwDcQG9PVtDLX1XerfNMnsgiefXiP6m41mayH1ohbBjrG4NS/IBY
	 yW5qjigS/WkVFR9dRofdk8dPbQxIWjgeCVC2ZPeZPCSeSze73tAzx/mvcBbzOCKW0DMAP
	 ERkQLMBrVZdMZk6B2XVXPSQAeWlvfJJWnG5ZiK7BAEf6AFwxjTFSrVZMbhORZHpxV4VcU
	 OVdxE/aY1XdZByooxrCbP8FOJopbBRzBFAd4DGPHQvJ5fgMVaTASvbY9NT/QnH2nuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHeciCl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561DB606A31D;
	Wed, 16 Dec 2026 16:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mHeciCl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3BA1F00936;
	Wed, 16 Dec 2026 16:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439802;
	bh=YkvRvfCWAUyataPW+bAg3nQlFgjLVZ2pYkk0tKkyA/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mHeciCl9S4aeAyUNLxEGhKO5+ZHOLdG214pHk15hZ97xlEHdnnIDfbZahLE3rK6gD
	 rlCi1qJLV4OtaTjNeA8QN0f3L9knc5f46qtCLlm901Bcv0p+g6nuCii3PfIKgkXbE6
	 PVEd/6JygNdge9YB438i408uhje57QaCNdVzJ/N0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 826/986] perf/core: Cancel hrtimer on perf_pmu_unregister()
Date: Wed, 16 Dec 2026 15:51:25 +0100
Message-ID: <20261216145348.717908155@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Peter Zijlstra <peterz@infradead.org>

commit 35fbc5a85891b2550425c7365ee3e011b505760b upstream.

Since perf_pmu_register() initializes the hrtimer, make sure
perf_pmu_unregister() cancels the timer before freeing the memory
it lives in.

Fixes: 9e6302056f80 ("perf: Use hrtimers for event multiplexing")
Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12828,6 +12828,7 @@ static void perf_pmu_free(struct pmu *pm
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
+			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
 			if (cpc->epc.embedded) {


