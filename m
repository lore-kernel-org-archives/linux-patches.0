Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440235;
	b=PPtot2UBv6lCOMmFSyljo6Tlc+dc5jMUWd2d/OexHs3GJQtRRMIeP8z1qI0iMpydwuPu
	 OW16+HuE166mZOxAlSz6Y/tBaaEDCGXCXtiboftM9nUG7HrV4YcyATxKhaBzFIxa+iJyv
	 rcbrSOGthB8MjYbyeQ6iMI/cUjylyroPzAoyqtWPhgWYGL15F03rhMMF6J82FyrzdM02j
	 RXti4jzOCm9xKryugwPKX45p5RDdpObtGedBiBErdybE/xOGK23R2ABmchjICZ/rDcF00
	 oDqq33Q+ivQkEhitsnEKghK1/rZE41ubE5Llp8KT7gaH0TRWmqbx12hKuX7mW5XaknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rgFMDQ/ZNWeO0YZbWOebyveGpP+RrGT9aMxIWvlCrsg=;
	b=RoPIVw/5L+uZIv3L7I9uFnpGQoByKxo66mje9nSEA6hN4/Vlq6upA+SCQbD3oHoFWUxZ
	 Md09hHwVHzewc1l/IxwaRDCpEDS6j0Obu87OWS9I6GOahJEkXkA1Ey5mUniP3KhwZiCGp
	 ILa/wPuEAAQwai99Odb/oIulFWGtQH2iXeq7SXo/cvzAmluusiWfiAK7AV5SR0h7/5iH/
	 m6OEIkxQJs87TJLCUdhy1A5QDYz8Eeyjx/ufqkHMssCtSqo6oIKGPCCi8q1bERni5i3/F
	 qbQTC7Ge/0Mu7UQ/3wt3apk6bsWgtgC4MY2OitKrlLrQ4W5W+snZNHRsKxgN9SZW2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4zCohvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C19606A31D;
	Wed, 16 Dec 2026 16:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h4zCohvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683961F01562;
	Wed, 16 Dec 2026 16:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440234;
	bh=rgFMDQ/ZNWeO0YZbWOebyveGpP+RrGT9aMxIWvlCrsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h4zCohvkUpVNh0yST6RXjiF1AAKNFiXx3dTb76VBZJfa/qsg0Vk1FPB/5uNXaHvUg
	 W5FI+WA7grkxBR2U44OJeoFttiL7j+CzQEyj3D/AjOMv6s7pPBEWr5samguXcmjXDr
	 fdpDVQ3ayj6drRtTJKNKtw4yCPUdphcRSH8kB5cg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 980/986] kprobes: Arm reused optprobe on cooling list
Date: Wed, 16 Dec 2026 15:53:59 +0100
Message-ID: <20261216145352.488575366@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit 1ffd6efb1b58e596ed70f660182803264a4c84d9 ]

A new probe that reuses an unused probe still on a cooling list doesn't
fire.  reuse_unused_kprobe() clears DISABLED, so register_aggr_kprobe()
doesn't arm it and the probe has no int3 until it's optimized again, or
ever if it can't be (e.g., it has a post_handler).

Keep a reused cooling probe disabled instead, so register_aggr_kprobe()
arms it if the new probe is enabled, or enable_kprobe() does it later.
The probe is then still unused when add_new_kprobe() force-unoptimizes
it for a new probe with a post_handler, which would unhash it and queue
it for freeing.  Skip that since a cooling probe is already unoptimized.
With the fix, the new probe fires.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-3-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/kprobes.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -1083,6 +1083,10 @@ static int reuse_unused_kprobe(struct kp
 	 */
 	op = container_of(ap, struct optimized_kprobe, kp);
 	WARN_ON_ONCE(list_empty(&op->list));
+	/* Already disarmed, the caller arms it only for an enabled probe */
+	if (optprobe_queued_cooling(op))
+		return 0;
+
 	/* Enable the probe again */
 	ap->flags &= ~KPROBE_FLAG_DISABLED;
 	/* Optimize it again. (remove from 'op->list') */
@@ -1600,7 +1604,8 @@ void kprobe_busy_end(void)
 /* Add the new probe to 'ap->list'. */
 static void add_new_kprobe(struct kprobe *ap, struct kprobe *p)
 {
-	if (p->post_handler)
+	/* A reused cooling probe is already unoptimized */
+	if (p->post_handler && !kprobe_unused(ap))
 		unoptimize_kprobe(ap, true);	/* Fall back to normal kprobe */
 
 	list_add_rcu(&p->list, &ap->list);


