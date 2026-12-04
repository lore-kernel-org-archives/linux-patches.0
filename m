Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385832;
	b=BWxfFy04a/q2eqph4h42K1wk9jB1y5lM+KVWJN/Oepf8/AiG1VFJaKctx2XV0wDbkWBz
	 TQyda6CCBxqA5c4C9BeiTm1ru6H02wxTQozs6GB58UPX748zyw6I/vs/+Ei5SC4ovPbpT
	 WeVp4vij44UvJI8ZCRAz8VtZdoEYULAswOFRaWNHRO2nSumm6fmjrgn3hOV0fk5AXJ1Wh
	 6JXss8HifY5ttrGpzERdBsNT+kb8v2W7u/7sVFDqcf7vjARdVC9ATh++LJdUiHlo903/A
	 T7EgQmb5oi87u5YQlN5yCIUKoshNrgwEFmkMbWN3gdn5e+IUBMzc1QFCS/ERoFHpvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Exo9CM9fsfhoPeAgpFCOgNtfy7OlfVvSlW2uUZ8wyU=;
	b=Onp6a9jUJFY22aTVfezwr+uoYQWHNrH2HPL7sQ96blG8fnFdYl/xsNA/whV1CmwOe5k4
	 Lwcln0ZUf9fkQrZ6kRL9NwvnREqaZ6i7cqjy3jXrXb0mxrH4HtZXsvj0xVs4GCkRl+QbE
	 qeOjLq+9u3gEnOGwGmNVMJLZzO+i02nwsotf2vBYIGokXA4zrMTdtqYT6n1y/LmXL26TY
	 JOkCg+5Xp4qYz7RAU8tdYm63VWemLqht/eJpmj88FKGn+j9cka1EHlqf3Fh55/R57rCBv
	 k8uSOgT09LBybVJTUf/RT3meflqzIcC0Vd3dPo/MzYUzFrXjbGXr4WlKf4Ui084kg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sbPumrFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91C4606A32C;
	Fri,  4 Dec 2026 12:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sbPumrFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6E51F000C2;
	Fri,  4 Dec 2026 12:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385831;
	bh=0Exo9CM9fsfhoPeAgpFCOgNtfy7OlfVvSlW2uUZ8wyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sbPumrFXJZ0mmglUfJNo+Piq1Zb4y2NWQinMI/dj/FIqneDkTR53FO07990Wff/nZ
	 Zm1uyMAME1OGJ95LbFlcfaOVdFcHLvqy8l4tHc1pVJ+dIFe8clfjqqw9cuuN/DtJDr
	 +BYDKvnlzwLcO8MNFJpGxoeYlz/fXUz05KWG8f/0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Huey <khuey@kylehuey.com>,
	Ingo Molnar <mingo@kernel.org>,
	Luo Gengkun <luogengkun@huaweicloud.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0709/1167] perf/bpf: Create bpf_overflow_handler() stub for !CONFIG_BPF_SYSCALL
Date: Fri,  4 Dec 2026 19:02:16 +0900
Message-ID: <20261204100720.535293824@linuxfoundation.org>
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

From: Kyle Huey <me@kylehuey.com>

[ Upstream commit 924d934393f98fa6a41d6ea27352faf79c2bbaf6 ]

This will allow __perf_event_overflow() (which is independent of
CONFIG_BPF_SYSCALL) to call bpf_overflow_handler().

Signed-off-by: Kyle Huey <khuey@kylehuey.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://lore.kernel.org/r/20240412015019.7060-3-khuey@kylehuey.com
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index d87843e368c16..047c0eaf18464 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9684,6 +9684,12 @@ static void perf_event_free_bpf_handler(struct perf_event *event)
 	bpf_prog_put(prog);
 }
 #else
+static void bpf_overflow_handler(struct perf_event *event,
+				 struct perf_sample_data *data,
+				 struct pt_regs *regs)
+{
+}
+
 static int perf_event_set_bpf_handler(struct perf_event *event,
 				      struct bpf_prog *prog,
 				      u64 bpf_cookie)
-- 
2.53.0



