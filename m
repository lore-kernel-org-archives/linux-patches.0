Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439899;
	b=PbrXsnoeZwJSF8TlMF002xxz46flawjXKzIVIveFCQbYyIqMuwdkvFCO/HA6nq+Hh7dk
	 lNF86AKxEa3EE6FPVbtL+o31PihUAQxzM1/VNsomo3d0FuwduggOPVtGPocmoVRTM5fbc
	 xNwG7Ff99FowVsQA4Glf3fNqRQpxapnUAmzrBHuXpGk/k/T7SDYv07Jsx9u59c2MbhtaH
	 RCVZ7WSvNORWQxATpyLuS/SBhR9qV1uLjPm0ZpMg0p/FWj389ORzVXI3/TakSlZsDYB8G
	 Rho2d0NS1N4DHcgC4JMCgPdp/4LTCb4u2kHH8qBxaCPaV0uBm19tecrKltsUT+vwK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ROICzvd2HHdXCyhxQkokONXgewGgTahfM+GSDJufMZY=;
	b=wh8w6pdbm71krtk2Y2LHO8dKrizRgn3AuGRJNiQV91puu2wzduYJK96ubD3pv2aGOFvK
	 uBjfXCLM3LDV2b1o1z3ytR54qYNYggpV9sL4XAbSwVjjm6xmaxma1OM54HwQJVl5QAtD9
	 MKsEuSTT6ZvOi3j7OVA/fbBIRU8oPOnc/AxLD3Eo6nxr9k/p7yB/F8ktNYzJ83YfJyKmR
	 fyE9FIaFoVuk6+Hyvy/iM92KL1jWODdO6WhQRJEApGFXdQ5frvyHkTO/kaejMIenWtkC2
	 LHkgxgH7hKtCMS3FyNvx0Jtq7tuYVA6h8jWGI6R614F9xmL71m0Ud/PBMQRMhd4eKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ru2EpySB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8068606A31D;
	Wed, 16 Dec 2026 16:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ru2EpySB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F6A1F01562;
	Wed, 16 Dec 2026 16:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439899;
	bh=ROICzvd2HHdXCyhxQkokONXgewGgTahfM+GSDJufMZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ru2EpySBlrNw/dDvLIBQoHfx1Ud2t5bkc4uYrp8YuIk47JiBb10CGGPBbm5xqCpKj
	 JXSP5mI1M2SZceQlycf0sjnjE/ZzUQbvlh47qRKbpr2bsRDDgrbyp9mSeqqztSYsav
	 /dyzdTD2CxZP6xXvx/GfFjhfskH6OwO2SVBbQdMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.18 861/986] ksmbd: fix negative timestamps being saved to disk
Date: Wed, 16 Dec 2026 15:52:00 +0100
Message-ID: <20261216145349.561176007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -331,8 +331,7 @@ struct timespec64 ksmbd_NTtimeToUnix(__l
 	if (t < 0) {
 		abs_t = -t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;
-		ts.tv_nsec = -ts.tv_nsec;
-		ts.tv_sec = -abs_t;
+		set_normalized_timespec64(&ts, -abs_t, -ts.tv_nsec);
 	} else {
 		abs_t = t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;


