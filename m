Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868591;
	b=0+K4mWL2L964D3b3j55OI3YvXdmyvmYzqVqV4WSaQfAw1QRfYoXu3DZcq/5Ts3GRmk+1
	 oocKUQiRVVXVtjpqkL68TkAMu4YN2EhLtMxXiffmw+0x9TuOVagDnzom2ayNGxtqLPhUD
	 M2HFnPOV8GB4TOalCM8vUGVxpULIr8GhS6+eMIQ0AR0lcfm6ZIGDPK25ciJ8HQ4R9fVlQ
	 1M40ca3m5LJgdLdcV+byswpGiZac4BL/ryXarP26RmSRuBPvPBhTqMXflw6gyc3aiPB6D
	 rK9gu5F3tLeMDCJfq4hTfrRIw7fr/lVZnOVICnPeegT4iL1Per5mDTo1uegWdSplBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QP5S1/pJqCEspEZ3WWLI5Sna10n3LsjNLHPoCaxRIGg=;
	b=3nzUPvMyJm2RXl0UcRMxBb0mn7vHw9xDVEB5TIuVE8nE+FBRwPLJcIMtoE3p0IfGgktj
	 GohKV/QT8RkUSl9QsEi/HHxsRxnX0QQCc6i3X2EXxjYyHVOE6eV14LfqtzRNvgTtH6/ye
	 WeoQ+SLvwLrb0BmCgSDJlQHL3E8uh54JymkNWLsMJOZ6olzeH+G4aJbVIcotzF/lR9RPy
	 lbfR1blWWQ4ht6gJNVCvS8cmhwWuUJHeQcYtsV56ZEjklEitl3KBLJsJGiVQgoYKoV2ey
	 8hWS4qhD8EEKsS5Rg9NgxGgpGbiijm2+BeCpk1P35bM1O2NeSGzXomTcGfmw4ZA1DHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jb9kdlG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946C7606A31A;
	Mon, 21 Dec 2026 15:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jb9kdlG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A9A1F000D9;
	Mon, 21 Dec 2026 15:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868591;
	bh=QP5S1/pJqCEspEZ3WWLI5Sna10n3LsjNLHPoCaxRIGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jb9kdlG0M5NPnBkCVYkdsJ1/dSREgaekxK/J/aIxBdqGlT0ks8WO1+6xMGi9Z8glp
	 2Ya5nfC8Z+pfUQkVNSYCY05Px/PIa9lAyZQwEVegxvXDWwjIyoeQgfk+posCMs0abl
	 mAoeX2Rsr+c9WaBb9XKPxg3UhwcXDbtodV2y6Tpw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hageman <jhageman@janestreet.com>,
	Eric Hagberg <ehagberg@janestreet.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 057/359] ipv4: igmp: do not send empty MODE_IS_INCLUDE records
Date: Mon, 21 Dec 2026 16:49:17 +0100
Message-ID: <20261221155107.335502818@linuxfoundation.org>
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

commit 6cb22dc8d3d2b03d5396d4a31879b79da64756e6 upstream.

RFC 3376 section 5.2 describes the reply to a Group-and-Source-Specific
Query. The Current-State Record carries the queried sources that are
in the interface's source list, and:

   If the resulting Current-State Record has an empty set of source
   addresses, then no response is sent.

add_grec() does not do this. When no source qualifies (stotal == 0) it
emits a bare group record header for both query response types, so the
host sends MODE_IS_INCLUDE with zero sources. Commit ad12583f46bc
("[IPV4]: Fix multiple bugs in IGMPv3") added this for a source list
that is not empty but has no source to report. That is right for the
other record types, but not for MODE_IS_INCLUDE.

This happens when the queried source is dropped while the response is
pending:

  1. A socket has joined (S1, G) and (S2, G).
  2. The querier sends Q(G, {S2}), for example because another host on
     the link has just left (S2, G).
  3. igmp_marksources() marks S2 (sf_gsresp) and sets pmc->gsquery, and
     the group timer is armed.
  4. Before the timer fires the socket leaves (S2, G). S2 is removed
     from pmc->sources but pmc->gsquery stays set.
  5. The timer fires. is_in() rejects S1 because it is not marked, so
     stotal is 0 and IS_IN(G, {}) is sent.

A querier that follows RFC 3376 section 6.4.1 adds nothing for an
IS_IN record with no sources. Some IGMP snooping switches do act on it.
We found this on a network where several hosts drop the same source of
an SSM group within about a second of each other. After the empty
record the switch (Arista EOS 4.35.4M) removed the host's port from
every (S, G) entry of the group. The host then lost the traffic from S1
until the next General Query, which can take the whole query interval
(125 seconds by default).

MODE_IS_INCLUDE with no sources is never useful. INCLUDE with an empty
source list is how RFC 3376 (sections 3.1 and 5.1) describes an
interface that has no reception state for the group. So skip the record
header whenever the type is MODE_IS_INCLUDE and there is no source to
report, whichever query asked for it. pmc->gsquery is still cleared, so
later queries are answered in full. Empty MODE_IS_EXCLUDE,
CHANGE_TO_INCLUDE and CHANGE_TO_EXCLUDE records are valid and are still
sent.

The problem was found from packet captures while debugging
intermittent multicast loss. The fix was tested on 6.12.117 hosts
behind that switch: 0 of 76 staggered leaves lost traffic on two
patched hosts, against 8 of 38 on an unpatched host that ran next to
them. It was also tested on 7.3.7 (UML) with a veth pair and a script
that injects the queries. Without the patch the host answers the raced
query with IS_IN(G, {}). With the patch it sends nothing, and it still
answers the next General Query with IS_IN(G, {S1}).

Fixes: ad12583f46bc ("[IPV4]: Fix multiple bugs in IGMPv3")
Cc: stable@vger.kernel.org
Reported-by: James Hageman <jhageman@janestreet.com>
Tested-by: James Hageman <jhageman@janestreet.com>
Signed-off-by: Eric Hagberg <ehagberg@janestreet.com>
Link: https://patch.msgid.link/20261211192103.207547-2-ehagberg@janestreet.com
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/igmp.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -622,7 +622,8 @@ empty_source:
 		if (type == IGMPV3_ALLOW_NEW_SOURCES ||
 		    type == IGMPV3_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->crcount || isquery) {
+		if (type != IGMPV3_MODE_IS_INCLUDE &&
+		    (pmc->crcount || isquery)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct igmpv3_grec)) {
 				igmpv3_sendpack(skb);


