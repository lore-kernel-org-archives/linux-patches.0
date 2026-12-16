Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435943;
	b=cbkkYDgrDiLUSF1CGMJ8EuERd06N9KRzs/Vx4grsZJsgNT5MUBxsE4k2Oo+RYu8Rddov
	 Q2+TRsITv3lpJy7eoZjqq5692xbrBXPjpdeOnG2HAGRr/nJOXpjjiNk53DG1fdornTz+g
	 6Y2E+RTcpk7NHVAl3Ky0D/bVH2TmPLTgdWXYotUtXUeBqys0vBzVZolN6q8eHotnCYSW1
	 OojbXZu+6iWcxkeCGDR9JMTRlwIyD1iL557HuWDveh82reQ6tAWlf5XpxB+tLaZcBKkXs
	 g3go5BlPxTF78UR79OhaXGpkyn1Ry1NVNj//rIEHrUs3ElNO4KgM6k10gjUq6DTmDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRmDZRV67Yf7KxF8kSW2XKZtF11vrVBgJEZL/yO8MNs=;
	b=f2Glz3xQzbhjgq8Y8e12Uf5JSO5p7VD30wmDy6PqDWAYQUpiJbOUZSfndRZ1lQO0qfiy
	 Mw+zXlrXJgenZvTR2KLrL7cokvuEq2BVrrhszhmfRleQmDusFm/mf6YA1FuEPEUFG/N+t
	 A599l0KHzctGCCZdiW2Yqj52aIgA2am1BbWhEofJOjFucCoxpVaOoQJKALyVbZoYqS9iO
	 jHZwV3N55ZCt9ffvcQxf2/05HO75L49N10AznMF+qBZqADAGibS31dTuzK7/2tu0R+Vlt
	 0OPUObZxnpVqr6Te+/BwjnzmUo8GBDkqb1qMUrDnpfmneUyb6MnYYUc6K6uyRgmmx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uFo4wM1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103F7606A320;
	Wed, 16 Dec 2026 15:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uFo4wM1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6713E1F00936;
	Wed, 16 Dec 2026 15:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435942;
	bh=JRmDZRV67Yf7KxF8kSW2XKZtF11vrVBgJEZL/yO8MNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uFo4wM1MuSG26C63GY4skgjkuYqveMRDdwEK1NYyRpnHTlSVc0wbDnndO8b1dfqGd
	 ikLl+WXBdCas3v7wC6xT572RZKSzy5zNQkOOannQ2rF+kcgnyHa5ED3QvU4XF7zu1p
	 NOiSWE3qPT50bBi+yuEB7gPLgh9LJYf+pNtQ0sQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0879/1124] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Wed, 16 Dec 2026 15:50:20 +0100
Message-ID: <20261216145404.831259081@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 82ebdcc2716d4d21acdc61fbe76bd3368f645148 upstream.

i2c_smbus_read_i2c_block_data() returns the positive byte count on
success or a negative error code on failure.  stmfts_sysfs_read_status()
checks if (err) and returns err directly, so a normal 4-byte read
returns 4 without formatting buf (exposing unpopulated sysfs buffer
bytes), while a 0-byte read formats uninitialised stack memory.

Return negative errors immediately and require sizeof(status) bytes to
be read, matching stmfts_read_system_info().

Fixes: 78bcac7b2ae1 ("Input: add support for the STMicroelectronics FingerTip touchscreen")
Closes: https://sashiko.dev/#/bug/linux-bd87edf0-6f79-4318-8780-d69205787e7d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: David Heidelberg <david@ixit.cz>
Link: https://patch.msgid.link/20261127201050.3532488-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/stmfts.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/input/touchscreen/stmfts.c
+++ b/drivers/input/touchscreen/stmfts.c
@@ -455,9 +455,12 @@ static ssize_t stmfts_sysfs_read_status(
 
 	err = i2c_smbus_read_i2c_block_data(sdata->client, STMFTS_READ_STATUS,
 					    sizeof(status), status);
-	if (err)
+	if (err < 0)
 		return err;
 
+	if (err != sizeof(status))
+		return -EIO;
+
 	return sysfs_emit(buf, "%#02x\n", status[0]);
 }
 


