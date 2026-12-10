Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917645;
	b=c80j/i1s6m9csdhmMmoq/2KlTlHrAPF4VqgfqlsZ80+65KyujW+JyIONcEZxVgug8F2n
	 pj+6OtoH3hJgKrck3TGTgujW7N0K50QsyMXD/5FWqz9qdJT0AOGFUnpx2hE4yv8OhsWDk
	 1nK1tG6dq78rCyvPTMdMebbhFxVP7v8VBqnfL8tjML8dH3iRZ8NHgiZlYYwlkVwmapsBg
	 hO2d1jibz50YCu/ZqfQOG0VrdH4iYzrdNC+1T9IEKaNTRo9ntER5H8nPNazO5ZQQADpxt
	 /WDW0IZK7IuMnWVkXOGqd7pFCMYuvfdZiGmycueyYhodCVFX6BGFNVHwgqyUtagXd+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xymzz12vNB90k/QHJEesp7bCDl5FswZ+O+fRVBo6vMs=;
	b=BYzfvra7iXzIQXw2J9zUOU1x1TpafMVtf2xFcHBsDDkAtSc1HxpVjZUdLKd6ee51QoaY
	 fdyF81Q5DrZwvLbrBlNw1mLBE2WTvh/FgOSGlrXiN8ucUI2qtXgZQz4zVzpSb+HyLENaB
	 lbe7p16JKaLVTAQ+s2HrsEJUeR6gdp3QHZMQ2uBNk+43X2lzABFnmEddkzOCrzPpDXUMY
	 5x8cyFd0qPoCrIl4QEI/nfkt2Ehu5oSYIY/0BNVLAoYV45vz+kJ61CMxZU1iqCC8+tXVD
	 y5ij637R6nzbnDn9O6zJvhcF5rf9fQetcWk5raWu5Rb9gW/LRbEyfN7LvDGRU4oUOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdj7OAng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7B060A2605;
	Thu, 10 Dec 2026 15:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdj7OAng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6AD1F00936;
	Thu, 10 Dec 2026 15:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917645;
	bh=xymzz12vNB90k/QHJEesp7bCDl5FswZ+O+fRVBo6vMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdj7OAng+rvAYu9Sapu+w+6vs/5YEG/c77+dCRjSEWnrWL7YyzbEnrQoSbONfUXfF
	 tAlMvylQ7Myy9BAATO2+RqoEgf8zOo26XchCKgEDxhnfg4fTLoOsMLbRpLPrHMQ6ub
	 i0G4AfjPX6DOWjDrImZDVP/pA7gGtV0yeZ02ID+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antonio Quartulli <antonio@mandelbit.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 302/443] tun: complete the zerocopy buffer of packets consumed by XDP
Date: Thu, 10 Dec 2026 14:38:25 +0100
Message-ID: <20261210134028.135574256@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Antonio Quartulli <antonio@mandelbit.com>

[ Upstream commit 3896ae4adf5ffc11ffd0f7f42c3923e8dc195e75 ]

When vhost-net passes a zerocopy buffer that tun_get_user() does not use,
because the packet spans too many pages, the packet is copied and the
buffer completed. If the copy goes through build_skb() and native XDP
consumes the packet (DROP, TX or REDIRECT), tun_get_user() returns
without completing it: vhost-net never gets the descriptor back, and
closing the vhost-net device then blocks forever.

Complete it in that case too, as copied.

Reproducer: vhost-net with experimental_zcopytx=1 on a tap device with a
native XDP_DROP program; send one 806-byte packet as 40 descriptors, each
in its own page. The descriptor is never returned and close() of the
vhost-net fd does not return. With the patch it is returned.

Tested in an x86-64 VM with the reproducer and the tun kselftest.

Found by the Sashiko AI review bot, as a pre-existing issue while
reviewing an unrelated tun patch, and confirmed with the reproducer.

Link: https://sashiko.dev/#/bug/linux-f9997fb6-303f-41d6-93e2-60c392b1856f
Fixes: 761876c857cb ("tap: XDP support")
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
Link: https://patch.msgid.link/20261113232843.2338734-1-antonio@mandelbit.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced upstream's uarg->ops->complete(NULL, uarg, false) with uarg->callback(NULL, uarg, false), since this tree's struct ubuf_info has a callback member and no ops. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index bf6703191b295..f71057e24d5de 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1838,8 +1838,15 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		err = PTR_ERR_OR_ZERO(skb);
 		if (err)
 			goto drop;
-		if (!skb)
+		if (!skb) {
+			/* consumed by XDP, after copying */
+			if (msg_control) {
+				struct ubuf_info *uarg = msg_control;
+
+				uarg->callback(NULL, uarg, false);
+			}
 			return total_len;
+		}
 	} else {
 		if (!zerocopy) {
 			copylen = len;
-- 
2.53.0



