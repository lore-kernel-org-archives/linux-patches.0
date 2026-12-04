Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383891;
	b=KGRCVekVYJrDfrYXPor6uQ8Zo2eATLYHUeHBWdoBAADzeZlvwSwP1q5R/Cpk6MAU8/3D
	 tKoPOib6zfHXS8VPFbVdeydQkZEONfcyz/eZbKVLX8rQd9f2Owj/3owzKOr3UiN+qCHZK
	 tkFbeOCpcYwKRt8Rw95a3SrYCAjYDkPyEA7B4xO/JnxWJ1Fm3c6oFFGCDXd5o9F8JjPVI
	 XuKJdXPGtqVbm8kPyNeK8EnZWgpuY0++Y1c8qLQtMH3tbr/N1ULmXbEfkYnUtjlFfChaV
	 Uax+t2yHXK2SI96v8ojbeXRTSnll+2VHU8K7CMB5M1jkPqYxIsu/oaHZO8eYYc+j9mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GW9HMRyZltvlX5SDTUUX3dvf72kb5H60UT5tzhsYWNQ=;
	b=Vvf+yZ6sj/8KI6IFbo9W5VMeFCJsdZNm4C933xLSzgOUUGOWdD4f+/3Cj2bElszn67lR
	 JHXwFeuXEFCXes4vylLDerHPmZCpYpc+hYGOul27l0CKrqWfvtSb3L3Ysoi7wh75qFXr6
	 1M+gsDovdJj1/jyxOESX96yxjZkxyL1Oq/r9r4wxTuLjXVjx6HC6Kq1tmlm+pwsYKrbQ5
	 8mJsdQWCW1fdS3ZK1S9EsSFJKJpDhU8vU4ggEgpEvqeNIt3YkuVdFaue9GI8JSjKCNLi3
	 Au19u9qsbjRLP9WUiDKEjc5sO1H7jtteelelRZH0VdkGvnw9UnYKh6+FoQy+IT9eRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XjHOiQUK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A3D606A682;
	Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XjHOiQUK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206BA1F00935;
	Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383891;
	bh=GW9HMRyZltvlX5SDTUUX3dvf72kb5H60UT5tzhsYWNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XjHOiQUKOoLYi3dkVOzQn0cIPjgsktVYz7tQn4PGrXzCktHszwar3Nt6JZT3XFQ9S
	 2NMsPwTGy+WqwbkK12raFRRSj7UuJtDC3M5kzxwetX8QhVoZ5rAIsOLiEXtViTcQ1m
	 sqbJtuLFB7fUDBg5Dd4rYJabNwjgymRV3y1sxcCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.12 410/555] ipvs: ftp: skip conntrack templates in ip_vs_ftp_out
Date: Fri,  4 Dec 2026 19:07:33 +0900
Message-ID: <20261204100625.352065832@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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


