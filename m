Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433548;
	b=xMCar3y7vy0XWSrAtKme7K6nRsfAN3uwB0S5pnPET9wlgwNShKchm5yYNXLavBEfKJRZ
	 AXyvV8eHv7UYF5GxH8UmQjWLw/iq6bNN2PGxrlCu0NUFc1nBBgOGJB5A6edU7tMkcMIho
	 6N8HSPScV+lc5rkHB21UKkUa4/McznmEU3xqjb6TxV/bPJe5vIJm6vlWL6ltWVnsFjtra
	 gzKe2hvC44fMmzrVXAxCua3TTmjPvvbZ3oF+haoikD6OGvLKvCpRniJLNg05y+d3q0lT+
	 wCO/ghULBV0yMAbrjA70HWUo1ngG8onIk1/AaFpD934G3X2wH92nKoFRLXspr3jlCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEYukRMIPtFiM4+/QivuG3jKhw4BAuJyFs221d6+pGY=;
	b=eRCiHddk35VXI7CARMb3iJD7pJ7QEfpetx9UOd8qcdkVuBUMUsJfzEm0INzYYKkeBRdX
	 1I+maR1ScZ59ckDp8qdnd7jUTPMJSRh8tAFXNTMILY2y5yjaw/lvc9NHo4B4uzyHxLN2V
	 r5FssTr5JK1XJd/0bgMXTi86ks3yH2jLT1vrT6Gz6oeADaO1wsmE6pfnApK3b2HT+Ng7g
	 rI04+5pf/s9o+BlbLsJfvDPtR1d8EitubNTdQoXicQyn9nghDyACIfcOHE8LJHhODsszB
	 +XQd4iFc+frCgUxSR52v1bHHHJaKBAWBEOFjBDzWakWZPb+30od87Gen4qDn9VT/Beg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3xLhpzD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0651606A320;
	Wed, 16 Dec 2026 15:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3xLhpzD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EE4B1F00936;
	Wed, 16 Dec 2026 15:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433548;
	bh=XEYukRMIPtFiM4+/QivuG3jKhw4BAuJyFs221d6+pGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3xLhpzDN/fyv4t5txwNIz8DzbCkwXdkqQyEIKohModvS8OLJsPrigMhLXrnoMVr0
	 XEh3FI0ruWjhvCHgifYzzovzsyJCSu2bP3pGKo1p1Oq6mqHBLJ6/2mdJFKG8oE1NmC
	 ibBf8HKxQFxGs+484VOaR7EAOcxkSnxcch9n3uBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0203/1124] bpf, sockmap: Write sg.start when recvmsg() faults
Date: Wed, 16 Dec 2026 15:39:04 +0100
Message-ID: <20261216145347.612937782@linuxfoundation.org>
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
index e2009a6be5819..0a0d807b17008 100644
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



