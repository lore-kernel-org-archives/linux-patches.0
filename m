Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386661;
	b=o/q5H/Ps5yuOc4bHxsDbtJ8skx4bSz/cpRp6l6UE/v3bZtMGhm8w5BDvn5f00ZJ1650n
	 FdZJlINIhRtHXP8pGGzk4pSfiE0HISiK2xSsaVVtKw2nqyEsGyIpuKRzYVXQyMOX7FvvF
	 ZLp5VE7TFWzCodirDP9c3/dfzf9KnKb3TgT2zbc5496UzKGk2QNerHLsjgXJuY2sgeZ+z
	 f/PoQpWvqY3OWXCVGHVHWM+VTdJsxMFYgXPa5BbA4+fYIO5XPNKiliReipCwy2mLI0ofr
	 2FKxAS8SFKqpZrgXh49OS68jSuqPm+TfOvGvPBvr0E8mlZ25cMjc0tcUKfWlSGMGSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HahAI193eyjrJ/90eoN7Cv3wXxtHfFofbuLR9RE4LPM=;
	b=tICCHAj6gzVZx0O8+fWMfDVaFIckbn/Esx663FWNF6/6tGKVRxrY0u/rlxBiSuXArUH5
	 YeHh/m+ryeEPiVOj1BUxeD3u74z7uFnb8dZ7gFouIfhtm+/8H5kTwaIJxDOIxty+erPX7
	 btgFrhMDrnNXVLAsHP5aD2SIg0BEbXa2GQUmLbfn+WPk2ZK87WI4eKWqkq7kVRCaZcaMQ
	 Y0QNS2kqGgBhirlJyFkww1yiYIBLvZbUFlQyzxs5G+K6JrIUg4EPY18GgFwv50K8V+1MK
	 vGkV4U4HkuLG7PCHnGfqtXWfK6MYBkCxGdpnRyRRrh/S2ttuJibHoALuYGv1qm0JHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rlf6MpQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7729606A32C;
	Fri,  4 Dec 2026 12:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rlf6MpQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CCD61F000CE;
	Fri,  4 Dec 2026 12:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386661;
	bh=HahAI193eyjrJ/90eoN7Cv3wXxtHfFofbuLR9RE4LPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rlf6MpQ1Sy/Q9TvWa1GCMPkAzt7Q1jEYarn3TFtWSjYtVi7B5RzSzFeDgOpYpcrHp
	 q5lSuPT/5vZiB2lvl8NXQdXtdsBR4kWCpr2HDH8NcbK+b3b6DKGEZxYrhL3s/Q6z06
	 ZByp8Jo/FHgnmC1laS82CCsXr0I0HbTQ/UX//+ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.6 1058/1167] ipvs: ftp: skip conntrack templates in ip_vs_ftp_out
Date: Fri,  4 Dec 2026 19:08:05 +0900
Message-ID: <20261204100729.755180047@linuxfoundation.org>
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

From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>

commit 4656934d460da68382cf91766a1ff2d0610554ae upstream.

A CT target hooked after conntrack attaches its template to a packet
that conntrack left without an entry. On an IPVS FTP PASV/EPSV reply,
ip_vs_ftp_out() then mangles with the template and creates an
expectation with the template as master. Deleting the CT rule frees
the template and leaves the expectation, so a later expectation flush
reads freed memory:

  BUG: KASAN: slab-use-after-free in nf_ct_unlink_expect_report

Reachable with CAP_NET_ADMIN in a user namespace.

Skip templates, as nft_ct and nfnetlink_queue do.

Fixes: f4bc17cdd205 ("ipvs: netfilter connection tracking changes")
Cc: stable@vger.kernel.org
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
Acked-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/ipvs/ip_vs_ftp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/netfilter/ipvs/ip_vs_ftp.c
+++ b/net/netfilter/ipvs/ip_vs_ftp.c
@@ -369,7 +369,7 @@ static int ip_vs_ftp_out(struct ip_vs_ap
 	buf_len = strlen(buf);
 
 	ct = nf_ct_get(skb, &ctinfo);
-	if (ct) {
+	if (ct && !nf_ct_is_template(ct)) {
 		bool mangled;
 
 		/* If mangling fails this function will return 0


