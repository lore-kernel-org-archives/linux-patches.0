Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440468;
	b=xPdnnKFPMP7vCGDzO+AcMf1n2iQbI+H5Rc/fiUwdN8Lj8o52hVEMhHT+XNxngGIfkOvP
	 WIjzPokr1o5UBmilkzTuQ7N3/1VYLntj+mXVCO3U5L7FAQvaQl6od+Puyi+QCEb5sOP3/
	 DwK6rDtqJjuVmGxYpY/D4WXog6/sbUHiHt20AN4b+44qfxmjlbLGTB+41DYH86pXl6w3Z
	 ziCr37z2Ma/y0Oe7ifNSbb5nFG6Nw/ScsVN+keKi3sdOcm43pve4ffBsu7F3ib215Dq0z
	 V3ypigCwXG83SbnfuQ8aJlXdDEfU8YylkMrHBKYHqLtBvKSh0yFR7SooI5OnEPvs4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oFvsrubHz1a5iIZb8XwyVe0ZzFXR4E+ZznZMq6NFKVI=;
	b=Idg5bQv9RnMSzGV8o+vOi7JENlbPCXExX7ddLGzegwfd0MYOqEd/CBT/u18Vn4Z8xCTd
	 pKemgmN1ofGpdiRLYTxtd8GgXGC2i+B/JbBchYXzH+2WhUg6SgImGqUdsJfZn71/5ndyL
	 suMZqYVS/6Rs4uV2Tww98VPK0n7bFjeXZdHCD+/rwtm5SPO9Dm+Y46zpT8EaWZahAaPOn
	 G29qFFg/ObTz8hGlkUkjfpXDATdt7EzdAyC0ThNYNUnmeLNGMpOb9YTCNsd7iZlGx3YUf
	 RYDFWenWwN2dh6SwDeKw8b7bkH92LmzIO9DsSkiJw3dZV0Pf90mM5KFAamjzM9LVnfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YW0nDVs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BD6606A321;
	Wed, 16 Dec 2026 17:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YW0nDVs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3C41F00936;
	Wed, 16 Dec 2026 17:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440468;
	bh=oFvsrubHz1a5iIZb8XwyVe0ZzFXR4E+ZznZMq6NFKVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YW0nDVs1GZ9Ru20WGAl/xyi0AhxCAqISTDUKq7gXa0FKK2R8+uovK8VHCX6NobyFq
	 /Qg2uxICxtyyshjfewUezCjL9HddcSh2+rc0g6nkn2gNfYG9z/XroAgAr5jPXenfZG
	 pP3RI9Dg7RwEruPfISCBmm5XaL+/NUMd4sJG6lPY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Sorenson <sorenson@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 079/747] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Wed, 16 Dec 2026 15:42:29 +0100
Message-ID: <20261216145307.806856277@linuxfoundation.org>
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

From: Frank Sorenson <sorenson@redhat.com>

commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.

When a valid primary TRANSACT2 response has been received (mid->resp_buf
set, mid->multiRsp true) and a subsequent secondary response causes
cifs_check_trans2() to return false -- either because the SMB header is
invalid (malformed != 0) or because check2ndT2() rejects the PDU --
handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
primary buffer) and, because mid->multiRsp is set, skips the
server->smallbuf/bigbuf NULL-out.  When the user thread frees
mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
demux thread reuses it for the next packet, resulting in a use-after-free.

Combine both early-exit conditions and, when mid->multiRsp is already
set, abort the pending transaction inline: set multiEnd, call
dequeue_mid() with malformed=true, and return true so handle_mid() exits
without touching mid->resp_buf or the server buffer pointers.

Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kernels < 7.0
Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split, and dequeue_mid() takes (mid, malformed). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb1ops.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index 5556601abfe9e..721e2de06ada1 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -405,10 +405,18 @@ static bool
 cifs_check_trans2(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 		  char *buf, int malformed)
 {
-	if (malformed)
-		return false;
-	if (check2ndT2(buf) <= 0)
+	if (malformed || check2ndT2(buf) <= 0) {
+		/* mid->multiRsp blocks the server buf detach in handle_mid();
+		 * returning false here would leak resp_buf and leave a dangling
+		 * server->smallbuf/bigbuf after the user thread frees resp_buf.
+		 */
+		if (mid->multiRsp) {
+			mid->multiEnd = true;
+			dequeue_mid(mid, true);
+			return true;
+		}
 		return false;
+	}
 	mid->multiRsp = true;
 	if (mid->resp_buf) {
 		/* merge response - fix up 1st*/
-- 
2.53.0



