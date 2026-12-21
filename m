Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869460;
	b=TZxxQ8ngyyTOhtGUAuHwC4qTDD5/3x80xV6abESodVEyuVoUhtMpSoOgy5GRQ94/fN8U
	 r2ethFH+UMeu73VSj/L3VbRC5bqp4XNoTdelD01MxeG0e5/8oJk2HZgvqWrLmRA3kbXkk
	 BMa0VF+Jg3nUcYOg31IHEOqnfaVGIjLaafJlPz6Yt2ylxXhvvesMVVnaFgCxCZBRs1EPo
	 kehoDMtRRLDSTkevLIQ0QfgvDDOmHmq3UG0jWFiL4eIS/QdWqlmm/Z1+ZIgRNIHdzqT6v
	 4Q9eNBwT7wPa0gy7HBqFVQfkMQSqM4QWmwKEN360Bp8/OE2cX2t4HKoB/wvcOCR8zDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jA7xZBDpPz7olR+hTB8q8Nhceud28XzPjBClPocCIQM=;
	b=rEHpK8/179mNcxJmj1DfRBmmKEjaOgiSlS6lWtcPVO7SoG1Rm2hCfdTYLrNte+3HWeYg
	 Jh45SNTgjgvaL2VFsRO77eXGVI6hqDFMu1mxh9jVRfPPcdWImCNnyGI9goIuu61NjILu0
	 tjXt6/rfsFnAt8IsPEOID3AIPVF0CLTq/1QbSn6Sayuj1V3as7zTRClQIq5n23yYnOSXI
	 bI/UaBlAmaBb5VjF7Lt1Xb2cioF7i8uJpjLeHiRkkO1arnxTkdDYllm1G5iGMwIy89QXf
	 A/JVgP82N4fLjMytsRdAKhSUo/UrXdXFfW76psAkvVESG4j5kjkJ6y95JcDiKQyn3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03u93lBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5F9606A31A;
	Mon, 21 Dec 2026 16:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03u93lBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB211F000D9;
	Mon, 21 Dec 2026 16:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869460;
	bh=jA7xZBDpPz7olR+hTB8q8Nhceud28XzPjBClPocCIQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=03u93lBf9YqUNvgIU2HiSEkAQB4xBj9Jp+IWwYgfzErUFgcDCQtAoWh79M+0rgv6J
	 RV8aUULHe+I6992vnaHWKjCVp6JlOx5sE3fJQGlDorR0MR7pK93ozS0tMggU19jlYZ
	 FcCENFoFgt1sQ7BrAOOcfl+KCe4TqnP8izxQqSng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Hagberg <ehagberg@janestreet.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 046/336] ipv6: mcast: do not send empty MODE_IS_INCLUDE records
Date: Mon, 21 Dec 2026 16:49:47 +0100
Message-ID: <20261221155104.398675226@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Eric Hagberg <ehagberg@janestreet.com>

commit 611c047256d4fe817c68a0a8561a0e27fe57c7f3 upstream.

MLDv2 has the same problem that the previous patch fixes for IGMPv3.

RFC 3810 section 6.3 says, about the reply to a Multicast Address and
Source Specific Query:

   If the resulting Current State Record has an empty set of source
   addresses, then no response is sent.

and section 5.2.12 says:

   A MODE_IS_INCLUDE Record is never sent with an empty source list.

add_grec() emits a bare record header when no source qualifies
(stotal == 0), for both query response types. Commit 5ab4a6c81eb3
("[IPV6] mcast: Fix multiple issues in MLDv2 reports.") added this for
a source list that is not empty but has no source to report. That is
right for the other record types, but not for MODE_IS_INCLUDE: the
host sends it with zero sources when the queried source is dropped
while the response is pending:

  1. A socket has joined (S1, G) and (S2, G).
  2. The querier sends Q(G, {S2}).
  3. mld_marksources() marks S2 (sf_gsresp) and sets MAF_GSQUERY, and
     the delayed work of the group is scheduled.
  4. Before the work runs the socket leaves (S2, G). S2 is removed
     from pmc->mca_sources but MAF_GSQUERY stays set.
  5. mld_mca_work() runs. is_in() rejects S1 because it is not marked,
     so stotal is 0 and IS_IN(G, {}) is sent.

A querier that follows RFC 3810 section 7.4.1 adds nothing for an
IS_IN record with no sources, but an MLD snooping switch that reads it
as "no sources wanted" can stop forwarding the other sources of the
group to the host.

Skip the record header whenever the type is MODE_IS_INCLUDE and there
is no source to report. MAF_GSQUERY is still cleared, so later queries
are answered in full. Empty MODE_IS_EXCLUDE, CHANGE_TO_INCLUDE and
CHANGE_TO_EXCLUDE records are valid and are still sent.

This was found by reading the MLD code after the IGMP bug was seen on
a real network. It has not been seen on a real network itself. It was
triggered and the fix was tested on 7.3.7 (UML) with a veth pair and a
script that injects the queries. Without the patch the host answers
the raced query with IS_IN(G, {}). With the patch it sends nothing,
and it still answers the next General Query with IS_IN(G, {S1}).

Fixes: 5ab4a6c81eb3 ("[IPV6] mcast: Fix multiple issues in MLDv2 reports.")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
Link: https://patch.msgid.link/20261211192103.207547-3-ehagberg@janestreet.com
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/mcast.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -2061,7 +2061,8 @@ empty_source:
 		if (type == MLD2_ALLOW_NEW_SOURCES ||
 		    type == MLD2_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->mca_crcount || isquery || crsend) {
+		if (type != MLD2_MODE_IS_INCLUDE &&
+		    (pmc->mca_crcount || isquery || crsend)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct mld2_grec)) {
 				mld_sendpack(skb);


