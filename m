Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436470;
	b=t7wbV1JQkZJhKbdIpPxbeX47kNkwtWgYku/nniLogbLH73Q+C/DxqSUheblP3B8Jn5sB
	 AVjsHYpk2pCP5vu69xePVPmmhs5L0PveiJB/Qfma+lo36NTnFU4TpP66hbWHX/7n7T/vP
	 JdS5anp91H9mk38DCvDp5k+7vA49iuIaKsrU+y9rH5uh/TFAxdR44VpkQkIk9RijWwzPs
	 fzCkVkcMXZ3Fhan8sIzwWufXwkYkLtqmLyhm3A9T0pvMKnJ4DBs4fTW8W2+n5nYMxDaMS
	 g5hi7HGFhtLT4a0dN3A0kK4SFaXg0IaDh5FNQYEmRK0eo6WIPVWCYwqbd9EOENYNcyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrJkKo+m5cWMQlyriwitDA0y9GJcqxq7WyUufKo5vtQ=;
	b=F9D8qp7q5r2uM5iWnKykjjnYzkEdbsnTjVLtc3mSuyhT8BB7TkVcECjEQbD7/M+5ShtB
	 pgugGJeX9CGj4TGXOssYejRclJf58abG0n58iisnAafWaZn5zjMOxxY3JXhyKZEPYEk6d
	 SuI64TI87lNOQKQX42yNiP90OvuxSZLKe6nEF1LnMY62CTetxVI5uOJg+TpK+34sOmIqs
	 tjaVsrYeZx0c8smrNUW6khcnCa1QaU156fbZS/0d0h+I0Lh67Qg9ktJLuPA0qvcA1vpXg
	 ETQJxpXKQWr01qY12jwJpH7Not5QGvireUp0hM0nVNGwX4r50R3inuazzlxEv7hZcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bl0tItQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8498C606A338;
	Wed, 16 Dec 2026 15:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bl0tItQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36951F00936;
	Wed, 16 Dec 2026 15:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436470;
	bh=vrJkKo+m5cWMQlyriwitDA0y9GJcqxq7WyUufKo5vtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bl0tItQCMP+5grUiSsXKBQdpo3pSxUuWD+Pr/mXIDrdWRT+3qZtjhkVVb9c6zTnfI
	 viffyXoCDl095xc8xo+8epwNIO5hy9cjXzDX2yWT+rmJAJbOA2DbEtApvtfyELCC1j
	 aRJrEQzecAaI9b5gKnQbjx9uVzVBNUgHQU5lFl3g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 7.3 1029/1124] ksmbd: fix negative timestamps being saved to disk
Date: Wed, 16 Dec 2026 15:52:50 +0100
Message-ID: <20261216145408.527928621@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -336,8 +336,7 @@ struct timespec64 ksmbd_NTtimeToUnix(__l
 	if (t < 0) {
 		abs_t = -t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;
-		ts.tv_nsec = -ts.tv_nsec;
-		ts.tv_sec = -abs_t;
+		set_normalized_timespec64(&ts, -abs_t, -ts.tv_nsec);
 	} else {
 		abs_t = t;
 		ts.tv_nsec = do_div(abs_t, 10000000) * 100;


