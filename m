Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869453;
	b=cdK/w7s7YlmtsosnxT7L6NICOpxiXRrPhreMcEpi90YZf1Ma4QYaQUZmgaZzIyJIl+UZ
	 x41W9rhgix+VvMj4EKkfeOEBxBamhDn7Cyu5gy8qbGRWhMb7OLDWY09Xa0PiwYfb3EN8g
	 f8wOok+4lL6hm8s7VBREb/KCLLEJ4gQGeT8d+WCDuOkqrXbWBl1H9pwTznNezrFb5uBTe
	 3k+yp4REbhW48o02qvYzWACf1cJDnO0iLPUilOefHK5ivgKtdfBrfFi6MwcmuvysqE3Rq
	 TiQLGoS0+ravV/7l6s7zl89Hy1j4HX96n9vVaNUvQdcU1cb/sUDKwJf8qSfqTz5g8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5ablxP9/3il0vuwfiXhAFIsX4EKB9qxPD7OZ/+QADc=;
	b=xIX7OwP0rlmBO8WjrKAeQaFf5KrA8Me8e63gSJv4rcOHR85ap659q3+tPzsEydk24m9w
	 boeQ9oVb8jhcLaNQhFriVALrj3pQegLT15cStk0Ws4GryYoz3u/gUK+rzmo7aogGGx/kb
	 C5+f977GuXlFfFFIeDLbhIXmOYMALPLQgYOQev5kBDULgUkKnLQEGOyftCZjLC6qTdJkI
	 fPXQxI5fp23WAsk/p2lcq3r/8G9dpjvvsvIgEkufllOw/7pbduJZssONoa5Rh7nV53bYa
	 ycVx5JGRUAaJrTevu67UPhprbqqepMUBeqMgFJwLbsZxTamcPUofeUweUpISgoQtZdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QQyebpX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18511606A31A;
	Mon, 21 Dec 2026 16:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QQyebpX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762FC1F000D9;
	Mon, 21 Dec 2026 16:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869452;
	bh=y5ablxP9/3il0vuwfiXhAFIsX4EKB9qxPD7OZ/+QADc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QQyebpX1FfiR3QXAZ1e5HRWqIl4SEwYS7SqYKJoWkmRHncVBt25EFdxCKDlVlXNy/
	 bjkKULHghr+G0xu4W4EzNJvacyQrSlQ+h+M7E6wZn9OfapvLeskPscmotIM0MeOqWR
	 9Rn+stc15sPZCnA0pDbxpE/C8yvjSQZMMKpmaHaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hageman <jhageman@janestreet.com>,
	Eric Hagberg <ehagberg@janestreet.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 043/336] ipv4: igmp: do not send empty MODE_IS_INCLUDE records
Date: Mon, 21 Dec 2026 16:49:44 +0100
Message-ID: <20261221155104.326675307@linuxfoundation.org>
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
@@ -609,7 +609,8 @@ empty_source:
 		if (type == IGMPV3_ALLOW_NEW_SOURCES ||
 		    type == IGMPV3_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->crcount || isquery) {
+		if (type != IGMPV3_MODE_IS_INCLUDE &&
+		    (pmc->crcount || isquery)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct igmpv3_grec)) {
 				igmpv3_sendpack(skb);


