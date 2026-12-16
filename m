Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436348;
	b=3hPmnyE7XVAzxr8u4VaK+VdFtq4gWKjzQMwRaM+xpR1gdGebiubSBKPC5lB/t01CtXlr
	 xXY4jvd4+ewDuiq+IFhrHgkz2ESrMdelq0PFH6MMG+Va8S6upTYrZ4soAL0IIs+EhZAN8
	 vqAhq3MEyN0S8PmF3eREmIzJe1gXLCdr0Ml88R58AF8VZscXnYfJH+tSlmq7XAAidEZam
	 zKUGiev9eBMCIo7iieh6oqt6MwcVwrOs9XR6mQdzZGAXJfqSRVKtojcuDdyPIhzbJ0noA
	 oYbdF6ieklmWnN9zZDLsLbs8XNvw8rf332ym2hlMbAJ4XKNKfP0jLyT/5DTtNaG7qFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l7/qrA+Slc+0cdWh/cqsXgjUPlbh6oi1dLLtNDRghPY=;
	b=xWEsUNC1WHzp1cZ2TPllJ9AM9m1ZzW8MRoBZA7uooGnIOjzVG29i26Nof/IlntNDjJFU
	 aN/bxRtohDtxrSqJC5Ju2UFWahnVwlAQdxK7J7dwgcYlqkawTsSWIbkDsI5SXJvtWW5yr
	 rPK3+BHh8hrekXvnvcy3FHALiQ6PZjeFVGEeaOR3dgiS4+CnxTu/wZwjB9St01FX4wDcz
	 hMj+tNJPmH0cGbiOrzojLa1QS1Qvxy98F97cxr8DyrG0d7qu63hjVG8SunQXnE+S5vX4M
	 Ph8VRdUCn0m6JVoYZ5E7+IaHn8UO2jXuDCY+KuUCUrynvIhv1/LpNqn22EhtFQFYTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9VJCneh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FBC606A324;
	Wed, 16 Dec 2026 15:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n9VJCneh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43BC1F00936;
	Wed, 16 Dec 2026 15:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436348;
	bh=l7/qrA+Slc+0cdWh/cqsXgjUPlbh6oi1dLLtNDRghPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n9VJCnehoir6W3DRMLXcr1q488bKBwIljm5Cx0DhxxnYavXm01Sq7zd56xuLfo4JC
	 hHj7KICLyswDY5frnuLNsOJt0VuZmPfIc4hqRvpo3fQKr561tJ85cOClg96oilVUr9
	 E0w/fND0vBJy8LN8KBsT3T9vHaK/9lj7SFljTGrQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0986/1124] perf/core: Cancel hrtimer on perf_pmu_unregister()
Date: Wed, 16 Dec 2026 15:52:07 +0100
Message-ID: <20261216145407.496237797@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -13014,6 +13014,7 @@ static void perf_pmu_free(struct pmu *pm
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
+			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
 			if (cpc->epc.embedded) {


