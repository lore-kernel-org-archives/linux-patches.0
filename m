Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440850;
	b=JsZrbgYT26tZwkjsMTv3NAYJB7a3SAweqrZn7DXd0SNZQQP3o0hVBB6iMTrCiMUL9Kfs
	 GaParUWhS8BhCt+VcIAtqGSD5Rkkvg5UtP2urTL0vefw5BJBLJhcfLpi+yp7IGcV0KPs8
	 4Jz1tFQVYvVuY9PxqqlAX5ffPVkdzZBj3n3DATaW1Qv3HsKjpxoaKM8sWGW/rDRQomylB
	 klDayihUnKbaacXUDk1HlqU79D6dcZwyOyJBDjMvMePZWVsxIKNAO2Q6Fmn4SDegfsrRC
	 wp6ZU28XhJz+gka7g8xc1Qkb4sRVRSVi5nklmpKPIWQQy+jL2HF3W8ks7oyeXcoQz0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tls/p+radJD4NiVWzaaGluvXPwiHGcE0h/NBURgYFBI=;
	b=zDdTxkRgzXxJQRYAFM8GHpd2xD+V61olGCP0nbFKjAPBxHBV3JOzpnWCfARIIPIJaVws
	 nmLJZUYDAkdS+IfO9x3DiuDZxpV+D+xD4YfcqbPtQkvsD14UgniRM0HHBOyqHOGjOQ3OE
	 gFNuHAD1nk8Np5pzpOUrBykXIQKIKvbm9yE9wSdwOHWLlImEfIrvIX7axXorajLyWsuNQ
	 Cl9m2p+ILKNkbSODXn6tvKhs+k+/7rbJdSWbs/Dx/eMarEpHKXXMyoWHCnIQwVg9W/dd0
	 nJ2QBVTG3vtKyfxnX8p8J4hmLNl1htbSNku5mmmeIeJUJofV8uf1+eSH8GICjI90V7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRkUpLul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73517606A31D;
	Wed, 16 Dec 2026 17:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRkUpLul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B956C1F01565;
	Wed, 16 Dec 2026 17:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440850;
	bh=Tls/p+radJD4NiVWzaaGluvXPwiHGcE0h/NBURgYFBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WRkUpLulkcetlw1z1b/Jm125L+XveaR5lQU1TJnfA/SmHkEzRHKsfnWx0uDQouEJJ
	 S2DhbWX8aqkoUGmBgYkKfRlaywlR8vD6Ts3L1MNHvDeXDgHpUy7fhHjXDUtiWUoMLF
	 EtbF5uSDSqyUJ8qjTj/K6G/yMvZ0FnYdTI6uxL6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 214/747] bpf, sockmap: Write sg.start when recvmsg() faults
Date: Wed, 16 Dec 2026 15:44:44 +0100
Message-ID: <20261216145311.594326804@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit b889ea1f6dbeab953a3b1e752cc1d4fda2c46927 ]

__sk_msg_recvmsg() copies an sk_msg to the user buffer and starts at
sg.start. After a full copy of an element it calls put_page(), unless an
skb owns the page. It handles 0 copied bytes as a fault. It writes the new
sg.start after the loop, but not when copy_page_to_iter() faults.

  element    0: length 0, put_page()   1: fault here   2: not copied
  sg.start   ^ today                   ^ this patch

Each subsequent call copies 0 bytes from element 0 and returns -EFAULT. The
user cannot read the rest of the data. sk_msg_free() starts at sg.start
too. It calls put_page() for element 0 again and can free a page in use.

Write sg.start in the fault path too. The commit in the Fixes tag removed
this write. Do not write it for MSG_PEEK, which changes no element.

Fixes: c9c89dcd872e ("bpf, sockmap: Fix partial copy_page_to_iter so progress can still be made")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-2-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index a2e10b1226c77..ba234b946c311 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -443,6 +443,9 @@ int __sk_msg_recvmsg(struct sock *sk, struct sk_psock *psock, struct msghdr *msg
 			if (copy)
 				copy = copy_page_to_iter(page, sge->offset, copy, iter);
 			if (!copy) {
+				/* The elements in front of i are used up */
+				if (!peek)
+					msg_rx->sg.start = i;
 				copied = copied ? copied : -EFAULT;
 				goto out;
 			}
-- 
2.53.0



