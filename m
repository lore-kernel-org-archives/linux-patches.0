Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444105;
	b=gxRO8HPszMsmvHoOjisGbQi4BYzSiZ+ru7MRIxv3w2U0ykNaq+D3dt8IGxZ0AGMhnNg2
	 8YdfbAHhUnTHlcA5AohZX3Wg+UaXtsr+1Bo2JduStFty2ozUIWZB7PA92/k+kRb44NIsa
	 oQ5vj7+KKmFejFbaosG9AWCDoWzP4SjCvTIwT8sF1fgal47TcPGyioef/YMHCC2RZe8Mq
	 KGlaID9wO93PdGUSsMC5Mc4EnadG2zr3JTmq9XB9ps4ilbe3y1T8TluTEshmr6dFGwFk5
	 U9WfcjrqaSUJzV8D+02rddiONLp5l3ihnzCK8ioMYCcuiZc7+AuHF0V0HeZhB04Ud/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6bvZsnrTe1dPCtTUqmER/+VZCObKAv9xvV0OlpDdXE=;
	b=RLgD30DGE00wt94nyAHnigGtfu/0ZhQyX8k2ZmBeQc+5HUGV9SyoCTXh7XsuniWPNZPO
	 6/JU/01SQ1IbNuRiJMbxKXfC56/DfJDr7T3EPpagi+k9LOmVbj4HWSqK+Aqt7r4ntsrgE
	 64acD8HfzJoBukvOgCv/VFw0MyTI3MY7TZLWjgcz7FboBxorOegWTzUOWRtjjHd7EHz6R
	 WZImBxKhUcUgn/TYwrTwjxBVdkfFoWDMS/Au3QuAHCrCAMCwKj37yjfBb6tvp9Q/62BZO
	 Mu2QgJis8+iuOChecwaal4XRI3KWLaH51gHYJ5W1uJ6p8QIyGyCSKE1ipTKPt7rIlEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H0WJmrHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FAA606A31D;
	Wed, 16 Dec 2026 18:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H0WJmrHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D68B1F00936;
	Wed, 16 Dec 2026 18:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444105;
	bh=a6bvZsnrTe1dPCtTUqmER/+VZCObKAv9xvV0OlpDdXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H0WJmrHTBijlynCPagOulmGL10QX/YAOSR7Ukl9KB7mYjLEKUkMTEKUp5vWxfr+q1
	 iTL7h0FxzHio3MVrOpNmpE3NWPsyNtNRcIy2PrhBhr4f7/oh4yeS4fuUUcxfqUE8zZ
	 Rle4rifLKprX26RNqUQ7Vt2t2OyWhhttnGwlK1mQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.6 624/631] ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
Date: Wed, 16 Dec 2026 15:53:20 +0100
Message-ID: <20261216145310.867764539@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: koraynilay <koray.fra@gmail.com>

commit 953e4f5a168238731a1ccf7c7631c83e19dbd7fd upstream.

ksmbd_vfs_fill_dentry_attrs() queries vfs_getattr() with STATX_BTIME,
but discards ksmbd_kstat->kstat->btime and unconditionally initializes
ksmbd_kstat->create_time to ksmbd_kstat->kstat->ctime.

Check ksmbd_kstat->kstat->result_mask for STATX_BTIME and set
ksmbd_kstat->create_time to ksmbd_kstat->kstat->btime, only falling back
to ctime if btime isn't returned, matching the existing behavior in
smb2_open().

Fixes: 5614c8c487f6 ("ksmbd: replace generic_fillattr with vfs_getattr")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.3
Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/vfs.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1836,7 +1836,10 @@ int ksmbd_vfs_fill_dentry_attrs(struct k
 	if (rc)
 		return rc;
 
-	time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
+	if (ksmbd_kstat->kstat->result_mask & STATX_BTIME)
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->btime);
+	else
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
 	ksmbd_kstat->create_time = time;
 
 	/*


