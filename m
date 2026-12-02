Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219345;
	b=Fa8g4RMiixEhI6tfK7BMKPqaR6GAunLfn8Mwuf0gr7V0e73lNwXpK2cUSA40EPxrIBBq
	 kyIxgIC6hVjOPNzG7nsGrsqZj4K4mTYvVHH5HHynhi667u9jbmbk/OaEW9jDhKtNs9+xC
	 bbUKVyvbe8s/vk2UZB8sj8E/9no2e87X94Uh7tr9YthCVh6DZdc+RVWqx6GS4JfCKXMCV
	 EA+BSQFT/TDpjqaF6PQeLemr4F61DA/SGBjww8NBEP6MXcYWs4ZXgo48Inz3cej7P1use
	 /5A0c+NVee5EI6MqUrPFkJvoM+TtNDGQ3IIP0JUIL58jSDeXvApEVjkrnFBWZQVEImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WaC6z6q0buRoHbpxZwaX3sX8lHrdYHHJd1gbJfr9BY4=;
	b=iBCxEwJsDYo4xSeSGz8caLWfOnVGmC+67iDBgX3N8s7g/OJJAf3zJb362ZV5XuqWlFob
	 /alv+emTgB8P6kQ2drjdnHGfa1+FX7uMMz7N19F841d4Vl1v2MGylzyAXYC3rcilKzuVQ
	 AtLygjVUztv2Qfj64AnrT4laaI9cCEaBVfce8ZOTRZJ7R5GQWXHsF7v3lwI8S6wRS2N4i
	 nmOBVEYuzrcoNay9TsTs7cju1dSlKPejyT66TScrbv3PFarUrOA0g4EG8syCZJidJCrP/
	 6cMVK5QftLBgNiAfdGUtx32HIl55b5oKAprYWP0eu7xlExiAXBgEYQIVVwWf50/7RRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EziWrM/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E28606A32A;
	Wed,  2 Dec 2026 13:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EziWrM/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB791F000C1;
	Wed,  2 Dec 2026 13:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219345;
	bh=WaC6z6q0buRoHbpxZwaX3sX8lHrdYHHJd1gbJfr9BY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EziWrM/WkKFZir7TNdGW1tiIbzijTqyQBi3gMwrdp/DsK8sv4Ld6ljMSmtsqhMR8C
	 ADxdGwR2oAlrfTmYfywquGO9ryJ53cjJwYQLPmXhCHS58jvBcCbrfoAORcu9XMFF1Z
	 GynEwtWSzV+EntOL7PXe90PpS008pakyaw1nCqSGRdRHpQYY9cxNjL7+x1/UXisOcd
	 ZkHQ02Of58KawQX66Nz3ocg9o99n2pDimJl4NvlLdA89Qv8Sk1DfhEv30i5EkZIOf/
	 rz31B+v8Rj6BvqIHpI7xG+cYSGPxBa3O20DzEw//A4p8JpG+FIof6YSya65+zuGY0e
	 3UTbeVSP+sfEQ==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	david.laight.linux@gmail.com,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	tglx@kernel.org,
	thomas.weissschuh@linutronix.de,
	zhanxusheng@xiaomi.com,
	glaubitz@physik.fu-berlin.de,
	Geert Uytterhoeven <geert@kernel.org>
Subject: Re: [PATCH 7.3 1970/2651] vdso/math64: Add and use __iter_div64_u64_rem()
Date: Wed,  2 Dec 2026 08:48:23 -0500
Message-ID: <2026-12-01-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130091652.1797360-1-geert@kernel.org>
References: <20261130091652.1797360-1-geert@kernel.org>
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

> OPTIMIZER_HIDE_VAR() needs #include <linux/compiler.h>, which was added
> in commit c1b910b270fee893 ("vdso/math64: Use OPTIMIZER_HIDE_VAR() in
> __iter_div_u64_rem()"), and thus should be backported, too.

Queued for 7.3 and 6.18, thanks.

-- 
Thanks,
Sasha
