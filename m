Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868601;
	b=uWhIztoY9RTbyKGlKV2Fr6ez797TPOWcs2wWLWzhICHUbNoNI/sJoZGa5pi8dcxf49hL
	 rftUeK6X06hWojZYdrIxfLrJ3igGiYFGIXUZIfmBJ6vDvQeKhnCd1Djsp2LNOr6o8/PSu
	 kfgBiigjsZNNeXYWV4/5wyb7T6ybbm4a/8UEnlbxOxgI0W7+i/D52fhAOPe0feUfQS86v
	 hxADJ0AnI7X+atR97dVsA32bVLF9KETYLjyY0DN4X1pXiR6DI0VjPdvfyoYSBSvfiyuMc
	 X7ydsTrhHZTvbXZpHKCDdLMdZfQwGAqwS8FVVi9a8skQIT+4wcCprriQYXS1E1OlGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jc7wKWVWhP0w0glJtZvGIV0m+F3pmx88o67nktQaj/M=;
	b=DFEgzfIaxVC6wdU36bbAoK0N6Ojzy8wmGeJUGJ1s00ClWQIwybmtp46OlNK+rEKIBhkY
	 g3qKQROmHPqr0n4yKp6f9Wb9ERDAhXKHtI2ZtxWEd5Z99gHbFce7qj/oKgVkgR7EftqJH
	 TtH02tjPm7d3LVPFtdrL6YkTaFX5I72TJCgzeyj5F8jemGnUPQYaq/t1flx8wX7FsSdyU
	 n7OpR0laeua24Birhae4ny/5ZEtnzMPXDKFZsPn2AHwHK63/SLld7uEPw7/04KSBst4Ny
	 zVYMqDgfJXzz/szWVmHFiLGB6rs4sbK4mNy1DUHhuP8qFJJGhf/1nh9uefoN/ohU6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XO5V7Xib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B88A606A337;
	Mon, 21 Dec 2026 15:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XO5V7Xib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A89E1F000D9;
	Mon, 21 Dec 2026 15:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868601;
	bh=jc7wKWVWhP0w0glJtZvGIV0m+F3pmx88o67nktQaj/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XO5V7Xibt6jkV4356VsQEzELYkSX8yoYUHoKdziFPwiInSB3tWUmitgjP7pd7600J
	 XYkPkHrBoEVmhlgxYxm1sqGCYH1uCoe5fdT6diSDUM8lRCKRrxymqr2uA8OdCr//kb
	 pjyyso4/bpN9MpftDfzjihuEU0W9uUDVaYu3Qg9o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Hagberg <ehagberg@janestreet.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 061/359] ipv6: mcast: do not send empty MODE_IS_INCLUDE records
Date: Mon, 21 Dec 2026 16:49:21 +0100
Message-ID: <20261221155107.428751071@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -2057,7 +2057,8 @@ empty_source:
 		if (type == MLD2_ALLOW_NEW_SOURCES ||
 		    type == MLD2_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->mca_crcount || isquery || crsend) {
+		if (type != MLD2_MODE_IS_INCLUDE &&
+		    (pmc->mca_crcount || isquery || crsend)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct mld2_grec)) {
 				mld_sendpack(skb);


