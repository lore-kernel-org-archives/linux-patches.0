Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444400;
	b=b8kzB0WSIqG+Noq3NcOtkjDpyaB24BTF+Sf885feEFY3zTbRwEITkebg131U/n3HJuZ8
	 dJR6afGUnXBRuMBWz+MjxJ7F+knqogc7McDetNOs1turRWsEcueOHZUxSD7wW6o6rd/MW
	 x2aZVQwh1da4kYZuUFSla1IIf3XQrxFdLScogc37GFc8biPdki/RbEul71VVC4qos4md5
	 HKrNHe2Vzd5vtpCPq/q3D9Jr+1nn0p8S4IdCpHbaFMXthoeaV4qvlAog60jwyLOgXEVuv
	 FqR1hk3h2D0ort01JLMKd5EQp9k+lazTCduc37M3XFjR+6hYB8tkVE834N3N9izpV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LILGjQfRqo56+7S6/M3Rdrkc8Gfgk9lgte63mLSlPMg=;
	b=5HXmr5IykgXZ15M/hjstwMpbkcH5PmOEhtzTj21cRn/b0j6k55fTYU3NlhgXmVuMIaYL
	 zQq/5l5L5/Oa7DySp3oTarZyPwLWm+s0nMyzQKsPVq3RHimBMHzvEyuTNJNOI0EdXsyny
	 hbaROtNm+0MXH0Gyia1mpGxOEzuE04U2pkCQIZ7GIf3nKwYA27m9II16coCcQk4bgeePG
	 wt5LEqo78790q5J8nXwYEreUC6BQGbA5NYAnocrYONubmFsNSVBvSe1DmlStKDnCAWgGJ
	 g/LUL+TajiSovow7ULGvGbcPReqcXXXw+cQh5zucR1fWR/M727EKSk00erXYdOFxYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+14pUPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1155606A6A0;
	Wed, 16 Dec 2026 18:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+14pUPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0E71F01566;
	Wed, 16 Dec 2026 18:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444400;
	bh=LILGjQfRqo56+7S6/M3Rdrkc8Gfgk9lgte63mLSlPMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+14pUPAXcoSjEROLf0baGax2SP6TOdtBvTOhsT1b/7THS2NWtlvm07uYd568+0nE
	 G30apZeU/qxoy8UbfjVqmd0HMOIs8LQBo02wwPwKpt5Ynb9hkv+Ge9+HetA39hV2cf
	 KPciG/7eFZfXzTZR1pyC1AVKq1ldQq38C7r9JZ+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frank Sorenson <sorenson@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 079/540] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Wed, 16 Dec 2026 15:45:36 +0100
Message-ID: <20261216145248.282627117@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 5c570cd238845..b32d24e9e0a8b 100644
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



