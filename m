Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869533;
	b=nXe4A9iylmcEjwOrftV4hU0QAjpq7WCCV1FGxQ+nEu1q3XtYau8Jri1yPIzFRkIlCj8s
	 bgsywlj/oqPZWtP10jy2nXRz089RlUOaBbrdBNQOqOeEySFyyJncryK0HQOSKxlainHLe
	 3R9Mo4lBbLpVU0XNNC9Xz16Au9F2MHecTlXiZIp5Gy1ZiTynIUjP8Je6izl8Uu4V2LmNB
	 VI1GdcQGex/7xmRkip6/TNe7lcbAssZ9eIcWAWVpFk6tdcvrFIZTqyas8bIVezi7tJZzk
	 VtPGIG3uClsvVaCjhM/Dn46bCbwGE2iPHsmGzlY51NX2xSxyF1Q3qp3Y8IYeZLTigvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvGyxDX4sRvLM4qaJ79Cg+YmwRjLNyiQ+d73mWxIfIw=;
	b=tV4C7y8zjJKVkQjUIAViJqK3aGQaizl+NDJMVI/EmIzFbJSw9LryZgva74rr3vE0bYtL
	 /U2BkHHUFAI5COIFi08sAj8sz0FnfgTb5vrPD0PqNt1kBI2v5pyQkn4b//2zTwE2W0aT+
	 VRlw+3x2L4gkDJvOf0kk+QiiKn8QvuMq4ePULCIMy89byu4Ws15Bcqkv+2JJPhqaW01kv
	 o0RD5Wv5AQlhwzfpFM0VyEG7MqRHRsrchYpnDuTeSpaujOwPHFnZNe3BeCG5FlzV6BGqz
	 3yIcncYE4iCuemLE81SIb/59AnvD0D23qcHtwuuyQ2hm+VznvdYKyuVW/Qt1kXbd5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xBKXk5fw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7371F606A333;
	Mon, 21 Dec 2026 16:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xBKXk5fw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E891F000D9;
	Mon, 21 Dec 2026 16:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869533;
	bh=jvGyxDX4sRvLM4qaJ79Cg+YmwRjLNyiQ+d73mWxIfIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xBKXk5fwSW2O/B0i+LD8za+PdqzMeWZaKJLc67Qj8nrdouEYIS+OcRTDeMK5n3kgw
	 S2nn+plBGtVjNu3PlpcZ9+jMb3YAGd0/GEdDZ5n2BTmX+BsErlir14PUzd+wRBIINq
	 NEmtYa0+blMrKrzXNxtOadllw5/Ftxvaa+Y8LJa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 072/336] i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()
Date: Mon, 21 Dec 2026 16:50:13 +0100
Message-ID: <20261221155105.001091298@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

commit f874f151d44b4468be3bd7c547535ee71ad055ee upstream.

mlxbf_i2c_smbus_write_data() rounds `length` up to a 4-byte boundary and
dereferences `*(u32 *)(data + offset)` directly. In
mlxbf_i2c_smbus_start_transaction(), the read path calls:

    mlxbf_i2c_smbus_write_data(priv, (const u8 *)&addr, 1,
                               MLXBF_I2C_MASTER_DATA_DESC_ADDR, true);

where `addr` is a 1-byte stack variable (`u8 addr`). Dereferencing it as
a `u32 *` performs a 3-byte out-of-bounds stack read (and an unaligned
32-bit load) and leaks 3 adjacent stack bytes into the hardware data
descriptor register.

Zero-initialize `data32` and copy `min_t(size_t, sizeof(data32),
length - offset)` bytes per iteration with memcpy() instead, preserving
the exact byte layout passed to iowrite32be() on both little-endian and
big-endian hosts while zero-padding trailing bytes.

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Signed-off-by: Ian Rogers <irogers@google.com>
Cc: <stable@vger.kernel.org> # v5.10+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261214181236.526590-1-irogers@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-mlxbf.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -578,21 +578,20 @@ static void mlxbf_i2c_smbus_write_data(s
 				       const u8 *data, u8 length, u32 addr,
 				       bool is_master)
 {
-	u8 offset, aligned_length;
+	unsigned int offset;
 	u32 data32;
 
-	aligned_length = round_up(length, 4);
-
 	/*
-	 * Copy data bytes from 4-byte aligned source buffer.
 	 * Data copied to the Master GW Data Descriptor MUST be shifted
 	 * left so the data starts at the MSB of the descriptor registers
 	 * as required by the underlying hardware. Enable byte swapping
 	 * when writing data bytes to the 32 * 32-bit HW Data registers
 	 * a.k.a Master GW Data Descriptor.
 	 */
-	for (offset = 0; offset < aligned_length; offset += sizeof(u32)) {
-		data32 = *((u32 *)(data + offset));
+	for (offset = 0; offset < length; offset += sizeof(u32)) {
+		data32 = 0;
+		memcpy(&data32, data + offset,
+		       min_t(size_t, sizeof(data32), length - offset));
 		if (is_master)
 			iowrite32be(data32, priv->mst->io + addr + offset);
 		else


