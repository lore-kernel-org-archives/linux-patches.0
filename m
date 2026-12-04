Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380461;
	b=5DikBM6DcBbUpFgtUw7+a0FKJlXYUfBiYK3/f1Hn3yx9JkU06QLiURGlFzwTTMmku6x6
	 IZ54CTXJKbOyLpglGMmM4qmDj8evrBh4au5G5yiUS6kY8oR6h6GJdy8Mg1TRY6U/IRI+6
	 DdICQCet3R4UWIATznX6pLwfk2XhifMGHnYPyboV1hGJaYHw5AXxzJ7i+YTZyExjMeOxA
	 iyma2dz4KtAvwPLYjCEw+636MpYGNmBz/ADFHquwM9tIg/D/ECYwfPTAbYfsJ6uGOyoM/
	 9EjjSCD72fyQvfzmUv0iIaKjp36yyEQOkwxtE/zCqkOmTDfh9BH5VOJmylsnEiRGEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=19OiXP7guD/MM/Wo1QxGpGxkK/8AIfogk1kJvYnopO4=;
	b=S4dnKkhK69IokAhmoWb8u7Kjk7Pf1lbuLLdHdpo0vYdqFL2xgK3U1r+QjS8t1R8yd1K1
	 xvGNLCY2bL3dwOWN4JHjVaLRzl6Q6F/HnW/blpG6VBG7OTK/KuNP8B4Xyv9PSmrFBXt7k
	 t5U+7uX4l/2AwwTnbbV/gsp90HDnM6Noa95wjYpn+Thsg257b/LvgojCKOv8c/AKZg8o3
	 dInU+6WKOw45Sk7lfIOCZR4R5+1kJDsNQD+8P3B+oT43THQwERfxfRbA2hxh+uoJ21VT7
	 WkFY71bGVB+BCZ66ogeQFnO/03uHS6nhagwUPQ99V9fGhuVE6r/tAVteRMx65U33ccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUy9a8fw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79652606A33D;
	Fri,  4 Dec 2026 10:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUy9a8fw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D4D1F00933;
	Fri,  4 Dec 2026 10:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380461;
	bh=19OiXP7guD/MM/Wo1QxGpGxkK/8AIfogk1kJvYnopO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUy9a8fw2iCBIm21nuUZXvg+Bi498Vw/BUBe7mggj8elXy7pTucD02SwiVznx2ohv
	 B1E/awoxtHZRFR2wZ5xhPt0Paym7cG+G01pJOY80di8rDlaHVL10ic1C2SOq6fYwPE
	 +l5V/YADrGB50vAZ+pEcEPbN12UJOFaIaBmb4Cbo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 283/742] bpf: Take bpf_lock with interrupts disabled
Date: Fri,  4 Dec 2026 19:02:27 +0900
Message-ID: <20261204100642.565112813@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 2c00b6b35af0122f1b1fc0ea029bcb567fd4f1b8 ]

A program can disable interrupts with bpf_local_irq_save().
bpf_setsockopt(TCP_CONGESTION) can put the last reference of a
struct_ops map there, which removes the symbols of the trampolines with
spin_lock_bh(). Use the irqsave lock, as bpf_map_free_id() does.
PREEMPT_RT is as before, both locks sleep there.

Fixes: 5db69b0fbdc8 ("bpf: Make struct_ops tasks_rcu grace period optional")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-20-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index e5c1bc0100036..44eb17428fbc3 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -644,11 +644,10 @@ static struct latch_tree_root bpf_tree __cacheline_aligned;
 
 void bpf_ksym_add(struct bpf_ksym *ksym)
 {
-	spin_lock_bh(&bpf_lock);
+	guard(spinlock_irqsave)(&bpf_lock);
 	WARN_ON_ONCE(!list_empty(&ksym->lnode));
 	list_add_tail_rcu(&ksym->lnode, &bpf_kallsyms);
 	latch_tree_insert(&ksym->tnode, &bpf_tree, &bpf_tree_ops);
-	spin_unlock_bh(&bpf_lock);
 }
 
 static void __bpf_ksym_del(struct bpf_ksym *ksym)
@@ -662,9 +661,8 @@ static void __bpf_ksym_del(struct bpf_ksym *ksym)
 
 void bpf_ksym_del(struct bpf_ksym *ksym)
 {
-	spin_lock_bh(&bpf_lock);
+	guard(spinlock_irqsave)(&bpf_lock);
 	__bpf_ksym_del(ksym);
-	spin_unlock_bh(&bpf_lock);
 }
 
 static bool bpf_prog_kallsyms_candidate(const struct bpf_prog *fp)
-- 
2.53.0



