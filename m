Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379488;
	b=YFYvGfCynf1ZwKJN3fD82AaJ+zPD2nE1TNzui/oRv7OF/zbOp0dMCQTmUVJw7ojOjNWH
	 Zj7djQySxGHFErZN3VMCSJsACTmAf/aPLy1aBOfBFwYRZFlEPfkGex/Tme7hRzinCTrL4
	 JI3oh9GR05LfxZaxuQIL2VDOpnc0CAZQZukFkj8XVSOjqQepEr1X+eMNsAniBrrlwrREd
	 Kb2hoV+GVh4oE/wM4IPQ7UlMawKqhUKcbzuTE2pPb6iea8HagJft6jeVtAWDCkpEwmKTF
	 jQtiT3KHJ4P7W5kYlpt7Q3Z2y+Cm8RSaZbGOGeP5OEaisT9YULK/GLYEJcB5iNPp36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UObHKKSiskq9PXAz1SWkRr+kUvvQblzapw/Zpbo58Aw=;
	b=EDXFo/mAdxB7PuigrjaAXjV8YzguiEJ7OVThHwsSML4iScaCdmUPuQA/h9s6EzKsAvnL
	 1F/UqJR4tHepC/Ec3uuqGzUV8z8NDG17FgsssMogRfDm1pVJkEDDG/4rV3uErRRZgPxc/
	 worQb9kQXxmxIScG7Q6lHG8C56DVojdyxOxR5aSyG/tNbzp1FEjlGI9osBly2oLGqwVbV
	 jJ8enxqPwcHz8yC3wWDMP+C3aOzGLbdsa0LTCG8gLeO1k4EgN/3XwV0Y5LYGZHAA1mntT
	 gAZttnwngEwuNREtjC4zMeF3gueEJ/mk8jmjkC7odjf9CwQ6em7ZDPePzKa1PWe7siQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AOZHIsIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84123606A322;
	Fri,  4 Dec 2026 10:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AOZHIsIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0419F1F000CE;
	Fri,  4 Dec 2026 10:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379488;
	bh=UObHKKSiskq9PXAz1SWkRr+kUvvQblzapw/Zpbo58Aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOZHIsIFjgjrjkIyzZoLaOUQz/h17RiuiTrwCLUgFcUQe+Xwkg6gL8hDn9CIxjHcR
	 483UMBtO1C4c5uVzyOdRxHpK/YvCgBpoWT+Z4kQw6zvLZSCSZJW0Y40qenbgefWgdk
	 9QrCOvIjPDei5Ir7PUY8zgy3fubTv5Ob+DhzFxac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	BoBppy <inkxiao12@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0006/1167] bpf: Drop inet_conn_established from lsm sleepable hooks
Date: Fri,  4 Dec 2026 18:50:33 +0900
Message-ID: <20261204100702.216358924@linuxfoundation.org>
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

The backport of commit beaf0e96b1da ("bpf: Drop task_to_inode and
inet_conn_established from lsm sleepable hooks") to this tree removed
only bpf_lsm_task_to_inode from sleepable_lsm_hooks.
bpf_lsm_inet_conn_established is still listed there, although the hook
is called from softirq context and cannot be used by sleepable LSM
programs.

Remove it too, which completes the backport.

Fixes: 26b380a3ca0b ("bpf: Drop task_to_inode and inet_conn_established from lsm sleepable hooks")
Reported-by: BoBppy <inkxiao12@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 7904513373672..411622162659e 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -305,10 +305,6 @@ BTF_ID(func, bpf_lsm_file_lock)
 BTF_ID(func, bpf_lsm_file_open)
 BTF_ID(func, bpf_lsm_file_receive)
 
-#ifdef CONFIG_SECURITY_NETWORK
-BTF_ID(func, bpf_lsm_inet_conn_established)
-#endif /* CONFIG_SECURITY_NETWORK */
-
 BTF_ID(func, bpf_lsm_inode_create)
 BTF_ID(func, bpf_lsm_inode_free_security)
 BTF_ID(func, bpf_lsm_inode_getattr)
-- 
2.53.0



