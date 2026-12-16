Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445669;
	b=EV3wcmjCIlSG3H+jTlvsx69nLaACiZGG8e2EnEAjgl/hRwegQ7nD5DSLulIwmAFO+puA
	 1cJLD9bINlu4zLBt6BTDLceVzh4jlhbo7EbNe3jV5IryohFV008/l9F/IiUTn3T5SJuuI
	 wBVKtq9G7n1dR0XmUR+mAUWLwOifgSDOswAqJ1lXzSNXBN1AOW8987zlP1tDZWAdmHwkQ
	 xwlA3yBEouDmnHwCOWG/3ISRLFvWVDksexy4wxWmzLw88O73U5R5TSmizrOhjOoiZV0yD
	 7nrLcVCFIGoVLMaheD3kOUDl+N0WBhzXhIPmL3TPa4gelKFcH3rH6l+EyGt1fCybZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1vNMISOSL2TLzidF1z0XgRqk97PdhD+d9CzqensQDQ=;
	b=NmafjfSix33nkicea8wr/Z0UPdRdoXf8chVaYTv06664OVv+2bVk1g1tJuBoT/r8fBKs
	 IDBQQXaxtfmhrW3+cY5EkQSkRDJ0obLBlqJFFK9QJG2o8wzoFDFjvym65RR9TOT8lrF4Y
	 LZfcAyZ8QP1RwU/WIruS7QVtdy/CkELKoAVfN71/GuHdXp0m9uImmA2wGV8HG/khf5mhK
	 KDqJIY7raOMHfLQkGtHkxczoBE5fcLo/WZ1KDEBt0nE5S4obnIjJWcd6eMS2tv3Tw48RH
	 r37aStxfhNbkQStqcOdxFXOvnsE6dJHN8WaJMMfTacKoMi33Of3osXgE0jBa+1hIckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Phs2zRyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BB0606A320;
	Wed, 16 Dec 2026 18:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Phs2zRyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AE71F00936;
	Wed, 16 Dec 2026 18:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445668;
	bh=r1vNMISOSL2TLzidF1z0XgRqk97PdhD+d9CzqensQDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Phs2zRyXkrrkxdu3i5J7qM5WWlixJXr7IBOZeQoVugsrS5nh1qw2hdvZRsVnKj3a7
	 CQ5PzFluT/ZFcVli8g5klPMJr8JU8SWH3NzKcJbcNUBIMpQp+v/Xt012rfpcyHTLyI
	 BxcOZIaAwZcMYe6GA9ogchDjGMWjbIo5o2BbJ4aE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.1 535/540] ksmbd: fix negative timestamps being saved to disk
Date: Wed, 16 Dec 2026 15:53:12 +0100
Message-ID: <20261216145300.947222034@linuxfoundation.org>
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

From: koraynilay <koray.fra@gmail.com>

commit f2f961e0983c8f339f842e1a8c351e6963793868 upstream.

When setting a timestamp before epoch 0, ksmbd converts it from NT
format to Unix format without normalizing it, leading to the nanoseconds
field to be saved (on-disk too) as a negative number, which leads to a
garbled stat command output and a reported +4 seconds in the timestamp.

This bug also violates a struct timespec64 invariant, as documented in
the set_normalized_timespec64() kernel-doc:
[...]
 * Note: The tv_nsec part is always in the range of 0 <= tv_nsec < NSEC_PER_SEC.
 * For negative values only the tv_sec field is negative !
 */

Reproducer, with /tmp as the local filesystem folder exported as [test]
in ksmbd.conf and /mnt as the smb folder mounted with mount -t cifs:

  mount -t cifs //127.0.0.1/test /mnt -o username=user,password=pass
  touch /mnt/test.txt
  touch -d "1969-07-20 20:17:40.123456789" /mnt/test.txt
  stat -c "Server local (/tmp):   %y" /tmp/test.txt
  stat -c "CIFS client  (/mnt):   %y" /mnt/test.txt --cached=never
  smbclient //127.0.0.1/test -U user%pass -c "allinfo test.txt"

which prints (stat output is garbled because of negative value):

  Server local (/tmp):   1969-07-20 20:17:41.()*+,--00 +0000
  CIFS client  (/mnt):   1969-07-20 20:17:45.+(/+)*/00 +0000
  altname: TESTT~K6.TXT
  [...]
  access_time:    Sun Jul 20 20:17:44 1969 UTC
  write_time:     Sun Jul 20 20:17:44 1969 UTC
  [...]

Fix this by using set_normalized_timespec64() in ksmbd_NTtimeToUnix().

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.3
Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/misc.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/smb/server/misc.c
+++ b/fs/smb/server/misc.c
@@ -329,8 +329,7 @@ struct timespec64 ksmbd_NTtimeToUnix(__l
 	if (t < 0) {
 		abs_t = -t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;
-		ts.tv_nsec = -ts.tv_nsec;
-		ts.tv_sec = -abs_t;
+		set_normalized_timespec64(&ts, -abs_t, -ts.tv_nsec);
 	} else {
 		abs_t = t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;


