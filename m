Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385467;
	b=gQj4rz1yOCK06MUfszpAECuEICaSYzV7WT82GRrCMptDekQIPa1/odVXScw2oq1CVwec
	 o9RJCuzqUlEgIzwjK12pv+7BfRVNJEAZkNq3oU5pEtpQE7TggAE/hmY+ciWZwaEjcqj+S
	 tZ3XEraAlDmRju4mxP1WvT1SdHHgU0PwZpFE9GYUGDt9UT0S0EbPYdjKp9JLtuALeM98T
	 rtcRNQhgUiG4NK4a3CiD7QEw0FL4l9Bz/SXJz12fFypRIaVXJGLjsF11WBMk4uMsQ6hfg
	 P327MX9Hc6DVtpT4lFbWKhGCax4Ciz1TNcNkZfjM3I5YsjkhnEbGFoA2AQ+H0KaZO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YTJN3mB+opF3IU42J5NiyZqk5rb1K1XzlfIK9iAw4js=;
	b=qO7qW9XTMmk75arLBlQCF2Lg9OihPY7SG/zyD40yeJQjBqZ3WSwPiFrJNV0lEmvbHM4B
	 uPhD6KOFWtw6UFrL6t878D7kDFZghUiDXt3I5fO+3YJYbLbpjn2qQPV09+ZHru8504HRg
	 IgqP+5qMO8lKU4d8cS5AXwfG4ZhAIuoM6vKTo8pY84SJpKvIhgn30+W9xIYwRX1KBSbsi
	 UD+FLjLF0/+iYTh2Q+9Dehugi0KYYIr/nY3q1Au1gt0GrLgEb6TxnpRV2r39ZQy2SDGyD
	 0LllzjRHHlbL8+UMxrQJr8n0AOTH9eSt503rxnySh7QdLFc7WH6YdTzvVezG5VWigeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=embB3S+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB71606A32F;
	Fri,  4 Dec 2026 11:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=embB3S+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CC51F000C2;
	Fri,  4 Dec 2026 11:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385467;
	bh=YTJN3mB+opF3IU42J5NiyZqk5rb1K1XzlfIK9iAw4js=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=embB3S+nL8mdcTTy0SnIdMgcw+/sGaCTYYts2me+tjq/C3PwSUpqgbVHXbsGd6qIl
	 C62IXl+kFHD1DCnC7cD43UMsyy6Dn9BhsWd+LBuiGZvOIIV+Pheh8JsYth6np1Bni/
	 6+zvSO/PXWlJLXVv5BX1OiAm9vJzCh7t4VBo38U8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <andrey.misyrov@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Subject: [PATCH 6.6 0567/1167] sctp: fix ASCONF address change on single-homed hosts
Date: Fri,  4 Dec 2026 18:59:54 +0900
Message-ID: <20261204100716.818096921@linuxfoundation.org>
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

From: Andrey Misiurov <andrey.misyrov@gmail.com>

commit 5175b2fb34c77cf2cd56a290affa45412cb3a228 upstream.

Commit 9b2854f86f0b ("sctp: don't free the ASCONF's own transport in
DEL-IP processing") refuses a DEL-IP of the transport the ASCONF was
located by, so that a later wildcard DEL-IP cannot use it after free.

This also breaks the single-homed address change (RFC 5061 5.3.2). The
host sends [Address Parameter L] [ADD-IP S] [DEL-IP L], the association
is located by L, and DEL-IP L is now refused. The sender never gets an
all-success ASCONF-ACK, keeps src_out_of_asoc_ok set and stops sending
data, so the association stalls.

Fix the wildcard DEL-IP instead: look up the transport of the packet
source rather than reusing asconf->transport. Both DEL-IP paths can
now free asconf->transport, and chunks bundled after the ASCONF still
use it, so point it at a surviving transport: the packet source for the
wildcard delete, the primary path for a plain one.

Found by manual code inspection while reviewing a backport of commit
9b2854f86f0b; reproduced on a two-namespace single-homed renumber.

Fixes: 9b2854f86f0b ("sctp: don't free the ASCONF's own transport in DEL-IP processing")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/sm_make_chunk.c |   17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -3191,9 +3191,12 @@ static __be16 sctp_process_asconf_param(
 		 * packet MUST be deleted.
 		 */
 		if (af->is_any(&addr)) {
-			sctp_assoc_set_primary(asoc, asconf->transport);
-			sctp_assoc_del_nonprimary_peers(asoc,
-							asconf->transport);
+			peer = sctp_assoc_lookup_paddr(asoc, &asconf->source);
+			if (!peer)
+				return SCTP_ERROR_REQ_REFUSED;
+			sctp_assoc_set_primary(asoc, peer);
+			sctp_assoc_del_nonprimary_peers(asoc, peer);
+			asconf->transport = peer;
 			return SCTP_ERROR_NO_ERROR;
 		}
 
@@ -3206,13 +3209,9 @@ static __be16 sctp_process_asconf_param(
 		if (!peer)
 			return SCTP_ERROR_DNS_FAILED;
 
-		/* Don't free asconf->transport; a later wildcard DEL-IP
-		 * parameter reuses it.
-		 */
-		if (peer == asconf->transport)
-			return SCTP_ERROR_REQ_REFUSED;
-
 		sctp_assoc_rm_peer(asoc, peer);
+		if (asconf->transport == peer)
+			asconf->transport = asoc->peer.primary_path;
 		break;
 	case SCTP_PARAM_SET_PRIMARY:
 		/* ADDIP Section 4.2.4


