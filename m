Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383079;
	b=q/YTkmJZ/W9pvDIZDlLXWt0Th4KgvIpqaw/v1T3ACZ6Hi+gQ3intzmGn29wXaxRx01ep
	 LmhKtqCaot6fEELoSiR0+F/TfI6gwlp7cQwuAAnsNhCtJ+DeUvSvQleNVK2eaEBcgVyxk
	 VpPRjdwf3WWwwackIxA9A02iSCbboGt/4XP2mztyNYiVyhPEu1cGC4OPmSuuNGDmG/03i
	 nk2CdkfutyOWaE2dUkuQlrf7Ffw4jC3a9b+GVF4cgGuCifM/+ws29yI4RtvIvze4QRGso
	 jgrH1oqAnyRIl3skP3BCgAX9sMc65CscunxlSe3tXMKsT3UxVyhWRtAPzsEmFRbaZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VixhiISLgCrlWkOQdFDrPIgw+kaA3hZPn/OjI8911OE=;
	b=H5k8ASWYXCMen8Sge2JUiyocUfSDhfRXPe8OD8O0xUP3UtJQkm6ZbRaPQ67XjLsX4sNW
	 m6u2r0OLcZbd98L6ohOzf/JwX9zC41yg+5hw2Y2c8ty/2y+71WxP2k7PSdKTwZ6+N0fFz
	 4X4zDdP8dc628OsF/UE/7fvRpAe9/mFeoxbfR7g/+WP5OPIsB4XZNXLpE9C0sfEWDniTX
	 yiXfLfc+Ixcm+XYtvC0eshqE6w7gWJQ6NpMbhrRHqNUnLvbIpJLMWI5mIT4RVLmixeyb6
	 3AizCatitVztReWD/2+9/T7bdoEzllCns46jdcVPZiqNhS36WDh8i/aW7/3ibQOtJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E8XmIzcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C7E606A32C;
	Fri,  4 Dec 2026 11:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E8XmIzcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D12D1F000C2;
	Fri,  4 Dec 2026 11:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383078;
	bh=VixhiISLgCrlWkOQdFDrPIgw+kaA3hZPn/OjI8911OE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E8XmIzcrbtYQPx0zy6j7I7hvYHPZXX/Uj/u+pvtMzAt1LfxmBjjNYGvNQFepBneJq
	 d9RNHCgIg9YjpfxYJjjzMgibpXUfICGFiqiUHmoh+VLr1cTtdFvpAnZlK8Fge0DD5c
	 AHl+ozvjp/dX/7b9DlaRYUw2EDZVwQcXOch6q/To=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 079/555] kprobes: Fix error return and slot leak in __register_kprobe()
Date: Fri,  4 Dec 2026 19:02:02 +0900
Message-ID: <20261204100610.223942603@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 6a658cc2d605e5acf35e638c62f480460d5939cd ]

When arm_kprobe() fails in __register_kprobe(), the probe is removed
from kprobe_table and synchronize_rcu() is executed, but the error code
ret was ignored and try_to_optimize_kprobe(p) was executed, returning 0.
Additionally, the instruction slot allocated by prepare_kprobe() was
leaked.

Fix this by releasing the instruction slot via arch_remove_kprobe(p)
and returning ret when arm_kprobe() fails.

Link: https://lore.kernel.org/all/179375030756.247640.10859474201266455798.stgit@devnote2/

Fixes: 587e8e6d640b ("kprobes: Adopt guard() and scoped_guard()")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 585ddaf8a6af4..7c684df3110de 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1654,6 +1654,8 @@ static int __register_kprobe(struct kprobe *p)
 		if (ret) {
 			hlist_del_rcu(&p->hlist);
 			synchronize_rcu();
+			arch_remove_kprobe(p);
+			return ret;
 		}
 	}
 
-- 
2.53.0



