Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440649;
	b=hT+i1RpyG4K/zHSM/hXWvLCOtqUzaJBI10fgmIWt/C73x5erLoWa09Go0KxtEVLIJSlj
	 O/KhdmXsvlK76P3RWMlQlXOXYX4b6LnXbB6baLgvOt31o01y44/169mBt4cgKkLn0OoHH
	 tLZHnQpgptGdDnX+X5U+4fQA2HamBk/A21nYDwTYa1lQF+Qah9OVxjY3I1nOhtN/YYmpb
	 2YkEXwT4kQU1rFdbB13GGCJv8o0bxXzFenlMOxr7ADvWtbZ1jCND5YvNrQRYHuyNpKn6D
	 kbSly9QG4qrFzzcIBD3quAAG9sX13PPOlPsSKyfPoZDse9HkHXIv4deattpfkJMfIQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M51xRemns3jn/1T01/dHYoyC7qg/+AGRXVV0uDdrSFQ=;
	b=uI4F0F8ghDaHaQVLWjDoFTTL6fD+N5RSYvzhoVgPPg3J1ofu9iPNRudnL18x6Gec3Kpc
	 KmNoInD5clWlYwuOQgMI7sSzI687F2CI410OzWjZC3Ru5+mVhUrhxg3adnWpUdPUi9gTa
	 LiGlANNEGqoAsfJ5xAWGbupMT4dDO36aXmA37c0uIRnjMLhKusstKfn/CKSgVYsary4zg
	 WlnHXD5BOpbx06ZSTK6se+EIGp3JPvvLloyazFLc4b61UtfI2rVBx1cnNf9KwxM4u0Svo
	 zDVK9FnfWWO7DkFVwZ+Q+X4Pr+U7yw7VF/yo9854SAda2JobS6S3Dtn9rJR81mJLyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkICzl3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE65606A321;
	Wed, 16 Dec 2026 17:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DkICzl3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75EA1F01562;
	Wed, 16 Dec 2026 17:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440649;
	bh=M51xRemns3jn/1T01/dHYoyC7qg/+AGRXVV0uDdrSFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkICzl3sMwZT/5SgqmCa70bpIAGkaDEaQHVvwyz6iEh/qG9KNOVqAcxXIDBz3F/5K
	 tZusF9CqRvw5/3Ar186+ObHDEEQ3izrywHx/CSUrSbn98QPYBOwsxTBHdr7DWyhro9
	 hd6fTzratM143IonkeJ2kgJeMCKPkKc/96zGTKeA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifei Sun <yifei.sun@inria.fr>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 104/747] ipv4: keep scanning the leaf when a nexthop object is unusable
Date: Wed, 16 Dec 2026 15:42:54 +0100
Message-ID: <20261216145308.474826962@linuxfoundation.org>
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

From: Yifei Sun <yifei.sun@inria.fr>

[ Upstream commit 6f2096d28b9c14cadeafe4c30c6c841369a888ba ]

With veth1 on 172.16.1.0/24 and veth3 on 172.16.2.0/24:

  # ip nexthop add id 12 via 172.16.1.2 dev veth1
  # ip route add 10.0.0.0/24 nhid 12
  # ip route add 10.0.0.0/16 via 172.16.2.2 dev veth3
  # ip route get fibmatch 10.0.0.1 oif veth3
  RTNETLINK answers: No route to host

When the /24's nexthop object has no path on veth3, fib_table_lookup()
backtracks past the /16 in the same leaf. A socket bound to veth3 then
ARPs for the destination instead of the gateway. Fix this by trying the
next alias in the same leaf. The lookup already does this when no
inline nexthop is usable.

Fixes: af7888ad9edb ("ipv4: Refactor nhc evaluation in fib_table_lookup")
Signed-off-by: Yifei Sun <yifei.sun@inria.fr>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261126162538.2509994-1-yifei.sun@inria.fr
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/fib_trie.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/ipv4/fib_trie.c b/net/ipv4/fib_trie.c
index 258fe37d02422..276111095e877 100644
--- a/net/ipv4/fib_trie.c
+++ b/net/ipv4/fib_trie.c
@@ -1594,7 +1594,7 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 						     &nhsel);
 			if (nhc)
 				goto set_result;
-			goto miss;
+			continue;
 		}
 
 		for (nhsel = 0; nhsel < fib_info_num_path(fi); nhsel++) {
@@ -1624,7 +1624,6 @@ int fib_table_lookup(struct fib_table *tb, const struct flowi4 *flp,
 			return err;
 		}
 	}
-miss:
 #ifdef CONFIG_IP_FIB_TRIE_STATS
 	this_cpu_inc(stats->semantic_match_miss);
 #endif
-- 
2.53.0



