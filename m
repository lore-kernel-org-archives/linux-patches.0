Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439498;
	b=tgr1VfQg+H7dSRrHCW+7vo1TZGSRNcREWrcHBmqEeeZkR4D7gNpLP28FhWIJv2SjS5gL
	 1fNGQjQwVHY6pU6o9nImXgpE3U9tnXMNJgpsPBIQw1brmpz9RlbpfkBh8KOf6hYf2R774
	 lb396I9pxcbGmPxasBfvLqqTzTdzegCX3spL8MF1yuOzLi5V3KuZP97uae9Q7Angwro8H
	 C8m5x/FlGgCVa6GHqruAaiap0vPvrmefOywExbPC8vAnylOCPAAmRkdqFVyo1fyVOlFo2
	 /5hOfPvtL0+reZGjbPdCxnoNLsB7Rwr6Hdts4H9A9GoiJTPGgmYV1o6/2A5UAHgpOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MR9zQ05pBbj8d37NCSVHrWep6OdfYHIwOeMUiY2DYeE=;
	b=24xeCqdQb+GLukAA2Pqwe6dhsIiecyIW+ZlXq6geyvfmO0v/5mgigOzTMV/85iXrQ/5+
	 u+SmHuAVuAHqhbGkO7K5gPgCfPvsI1DY9yuAzWLO9EIpnv0QRIRXYm1N7EN57Mjz2Y1Hr
	 xdSxE+LTvAQkHhJhHHBUQfMnfYgd/Rdv6GDzxZ0OMB10hT5v8HTA6Z0PtiJeylb61oUQs
	 yK3HVRQ74LiV9xLEBtvtWMj8GBoFTG65nAdG2CBKHv3ymTFjqOqcm1Q9pqki4/M6KOEyK
	 tWHmvs1WsTd4HQYQWr+3ZUMN5yWOu6HNjf9ODUKYu6Y61Ifs7QnQ4SAHTcoKooesgFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxY172Mv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C01606A31D;
	Wed, 16 Dec 2026 16:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxY172Mv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABAB41F00936;
	Wed, 16 Dec 2026 16:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439498;
	bh=MR9zQ05pBbj8d37NCSVHrWep6OdfYHIwOeMUiY2DYeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KxY172MvnR7j6UCDQceHEbhaMjT2RBLGpTVodJz1/l0H1BQgeCbbeyLjt+wGVRz8T
	 N8ExZ0ztIsEB9iVQFeweaAtzKlkTG2Q4qG+N5lscA6GCxuYGT7EfyOurb4O+Ex7FxJ
	 wRLNLSzBs+hwO1rZrQ7uH9nwu8DnoCIqf3oKw/CA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 681/986] tcp: Skip congestion control updates for the same instance
Date: Wed, 16 Dec 2026 15:49:00 +0100
Message-ID: <20261216145345.229763565@linuxfoundation.org>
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

From: Paul Moses <p@1g4.org>

commit 39920e20d7e3adea0ae70955bd7984d7f54c9c16 upstream.

bpf_struct_ops_map_link_update() invokes the subsystem update callback
even when the link already uses the new map. For TCP congestion control,
tcp_update_congestion_control() then adds and removes the same list
entry, which can corrupt tcp_cong_list.

Return success without changing the list when the old and new
congestion control ops are identical.

Fixes: 8fb1a76a0f35 ("net: Update an existing TCP congestion control algorithm.")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
Acked-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261204064347.1236840-1-p@1g4.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_cong.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -148,6 +148,9 @@ int tcp_update_congestion_control(struct
 	struct tcp_congestion_ops *existing;
 	int ret = 0;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);


