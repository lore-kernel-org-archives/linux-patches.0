Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440338;
	b=IX/bOV/rixNMhN7r37bb/gg1NL+YliZXFQzSUiAsCOSHQ7fT8VSBhItx6uC0W7czxbvT
	 Jyh5uumfn/Hr4umICO9T0DX+oIAAlzmmZYIq/MJeLxh65qgjGTPDNEYbaQ4r+bZWGqVc8
	 BPYs5xUtD/LbxPT55CO5ZUVh8vPwVbTVVob1rczgTN9sjnog+AmlVZjKYV2HEr44aZmnL
	 i71GZ7EYCR1plkE4tdSqcg6doTM0XM3g7CnWXzkCPM5PzZmqDxU1xTkRuNa1CHE1K6Kz4
	 KRkhsgsYFWw1fUx6BsXnD3l7JfOEWGlBzOmj8DvLGjc8M0xDxOuaM8q6yqyi8Y6QAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqSYkLWpAmUmM+bsPeeG+IO28XCv0R2SZvzFKguQr24=;
	b=rYYEGMBeFGTynN0g4T8nB1Dn6ansVAQDMgWZiUCjxk9YzXAfsWCHRAjQemV5Yx8yqFIm
	 pnYZRSCockMT78zX0k60Hr+L9p0JkY9YakpTT0YQ3fuS9ShT24Jj6PQH5OcmR6CUXVyIU
	 ncuZYVAKn0BK/StWEMDC86Whe5plws+n+gF1tC9AFS9FbrouuB3pyoU0GU3YMQjSOtEV4
	 lGs5wjAIB11xybzIZIb0ZuymyKgvYshpz1XSAmA0uwDzge06Y3hhzIpJN9BtNNXukwIoA
	 hjrOIWNZ51+MzT1a3RmbDDrdo/FK5Wym+qMyp5sltwHryRmc2bcUzXEE2LEqFCc000w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxguHJDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6F3606A326;
	Wed, 16 Dec 2026 16:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YxguHJDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2F7F1F01565;
	Wed, 16 Dec 2026 16:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440338;
	bh=sqSYkLWpAmUmM+bsPeeG+IO28XCv0R2SZvzFKguQr24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YxguHJDSfF6Ge2r2CiwnGjgrF1Twu4o8c7fFSfFQFspA9mkquGl9rB6DYYtfqRHUq
	 NrNPiMVadnjGBHQ8ecCcIuUkSdivGCCzsX3xvj+5HcFQMvCsty3fmSRDZiGoJz/s+j
	 T8p7Pe2oPbl3/lNIuOqgaZxyODEYCMMHJvxm90kk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wentao Guan <guanwentao@uniontech.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 033/747] inet: reject unhashed sockets during timewait purge
Date: Wed, 16 Dec 2026 15:41:43 +0100
Message-ID: <20261216145306.447225529@linuxfoundation.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

[ Upstream commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea ]

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index b4aa6fcea0313..24f46e8f411f1 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -329,7 +329,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
-- 
2.53.0



