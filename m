Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911717;
	b=IIR7xXmwPiQKDRRJHeqRqwtpPE9uU8lv9PEwLo3Kmt8J6EBI0zBXTzqPfougoGBfk4Zp
	 5mbl4Q/+PuZ/4k5LqrkqLAbinkRGFQQY/P8iTMnd3qOv9HK4om0tMQ7hUQ19Zij1TIRTv
	 HLolIhMneZtkYwqmvKM7qUv6ELiq1SHOHgCe/tNCtS7GSzzO4MEGsFoSL1H390dgfqqzk
	 yHaBNn53Hvjy+c08LT7UZaFqy/SS4ohBA2l/eNd8sjJ0kqhWR0cMvnxgVtZt+8a6DVNxp
	 AQXw6wtn9XbHl/zvvYy9vhxgsOcXn3Y9CFUbQ5vxtkiUb+lmvf0hbtjn4TlrScclx/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1W/pgPCRyfllVwi0ePH999vfr/xSvd77jFds6VZrcLA=;
	b=MEx7o4ByWbOz4/ImVlV4FOwl3O6fJUl3vDO6hgjDadzIVVpvVIKb5oX2/MFkE44nz5nZ
	 gF+f1ZV5B4+05yh18M6W0nPiZOHbUCwxl9a3qlCwa4zGPIA1aptzq9L0lcHMNVqUz/HOC
	 9F6dJJpVrqZ6M/ngD2sXVZesRtOL7BhMqh38bp3ETy+hIuj6RMe6JEu9RzHPwQOwXyyiu
	 84yCQviSvHTmzPAocGPpTNEpVJtX2ILkMmwVXJ+Zl7uivufAAaZCbJgmBgImSslM09l/G
	 4Fd20eKts/74vUpcfoSU6haJEN2/RU0qfOLCmMkkKc94ilylMykzQu6yZ43h63tLXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ENAec/Q1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341F7606A327;
	Thu, 10 Dec 2026 14:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ENAec/Q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6281F0092B;
	Thu, 10 Dec 2026 14:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911716;
	bh=1W/pgPCRyfllVwi0ePH999vfr/xSvd77jFds6VZrcLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ENAec/Q1Hf/IiDJwB2V6dYeLV/Yy0nGubN2M02Xq6ywuMScUC7dxmhnr7xFBd6xYD
	 4NHPebuSrEnMusrlLnsl0O33ofY1xAxG7DMF2YfuT1jGiATbnTWhAHuzYq4F/NwNqO
	 LMoe7rIttP+A/dZonFt35JrFXjvVeCtrGEAVvso4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 056/588] wifi: rtw88: coex: Ignore BT info byte 5 from RTL8821A
Date: Thu, 10 Dec 2026 14:32:08 +0100
Message-ID: <20261210134033.467837843@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Bitterblue Smith <rtl8821cerfe2@gmail.com>

[ Upstream commit 658e3c836969e1624a7572c75684f54ec503c2ed ]

Sometimes while watching a Youtube video with Bluetooth headphones the
audio has a lot of interruptions, because the 5th byte of the BT info
sent by RTL8821AU has strange values, which result in
coex_stat->bt_hid_pair_num being 2 or 3. When this happens
rtw_coex_freerun_check() returns true, which causes
rtw_coex_action_wl_connected() to call rtw_coex_action_freerun() instead
of rtw_coex_action_bt_a2dp().

The RTL8821AU vendor driver doesn't do anything with the 5th byte of the
BT info, so ignore it here as well.

Signed-off-by: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/bbf06c83-d2ee-4205-8fbb-829e2347586f@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/realtek/rtw88/coex.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/coex.c b/drivers/net/wireless/realtek/rtw88/coex.c
index b4dc6ff2c1750..97fc7392b48a8 100644
--- a/drivers/net/wireless/realtek/rtw88/coex.c
+++ b/drivers/net/wireless/realtek/rtw88/coex.c
@@ -3095,6 +3095,9 @@ void rtw_coex_bt_info_notify(struct rtw_dev *rtwdev, u8 *buf, u8 length)
 	for (i = 0; i < COEX_BTINFO_LENGTH; i++)
 		coex_stat->bt_info_c2h[rsp_source][i] = buf[i];
 
+	if (rtwdev->chip->id == RTW_CHIP_TYPE_8821A)
+		coex_stat->bt_info_c2h[rsp_source][5] = 0;
+
 	/* get the same info from bt, skip it */
 	if (coex_stat->bt_info_c2h[rsp_source][1] == coex_stat->bt_info_lb2 &&
 	    coex_stat->bt_info_c2h[rsp_source][2] == coex_stat->bt_info_lb3 &&
-- 
2.53.0



