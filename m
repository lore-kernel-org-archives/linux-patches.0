Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434890;
	b=ifg6gwvbzD0ra79EFNyJuoh2LFHts8uYyuqDEQuB/P6PWXdhRqJmJmcoZmwIL6UnZ0zg
	 ca/rJUgmbT4KBGtVCLggfqqLhOkRFO+FrhsHYBYGPjFavAnUYYRnfjG2SazcgpB8onomZ
	 i5xEWrghlXbl4vG2KlUy50M9NHDBx42HfkWBV8OGNC19Db0ikBxi7fViRI77sAg2i/aQ+
	 FZP6moSKLyfepC96uinKz1yduSEeLmk9eiSw3VC5/mp8wa+6SU+nuiNmMvT3IG8/nBfwC
	 GfzksnPAB3a3tPw0Vu7ROBawzoWOd3mNMRKvIDw4aAPMb2mM/3ExxW9vLL1xqKMJqnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5P86q0B3/rOuBd/gA/qdPjB4oef/qElEmB/OH5fILrA=;
	b=zMMxfIGIQ0KheKVyDdQsRfyT/XfJINkAa2zvCnm6JkLnsfZgrVdlx+WDOykJ2vLb1P2q
	 33s7igGimlkmIAAPFFJtd+YjAMrtUFxBfh2dBzdosRzWlIzKHbzrj2pUL8YmUeM63qQW+
	 gSRtSTe78wBzULTiTaayaPg+YHa/7w9Yv1vjlgMxWro7xiALOWIV0GiGDbqKg66Z/rqHp
	 1rdvdaYF2b0iamwxph41f8Sl8JrWGs4+jW/6khypg/StW26DlU07KEDu46fw3wVvwwv0G
	 DO2ChkGMRBGON2kGplZT8PKKz94t8+BjE0hS0iiDwTr32fThMWVhUdCTg14+zc/SRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eLwjjuPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DAC606A324;
	Wed, 16 Dec 2026 15:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eLwjjuPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E301F00936;
	Wed, 16 Dec 2026 15:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434890;
	bh=5P86q0B3/rOuBd/gA/qdPjB4oef/qElEmB/OH5fILrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eLwjjuPUDSjDG91xxtaJmuitC2Cg0cy4Eicebi+ntfBFynUatCz08/ds7Ff874Bky
	 FLxvd2Fs9KCD35FpyU8N0LX/yQhb/q4h5c9pcy7pSDXepqyA0ph6ViQuNLZMdbGrSY
	 PUrrd/wcw/HoJRv/fy3q5P2dB6Tb+JWqhbNxQxow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling0805@qq.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 7.3 0506/1124] can: netlink: fix IFLA_CAN_BITRATE_MAX attribute sizing
Date: Wed, 16 Dec 2026 15:44:07 +0100
Message-ID: <20261216145355.152954658@linuxfoundation.org>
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

From: Zhu Ling <zhuling0805@qq.com>

commit 0bfb76b7c9274566cbcfe264e376dc18ad405059 upstream.

can_fill_info() emits IFLA_CAN_BITRATE_MAX with nla_put(), which consumes
space for both the attribute header and its aligned payload. However,
can_get_size() accounts for the payload only. The resulting underestimate
can make filling the netlink response fail with -EMSGSIZE when the skb has
no remaining slack.

Use nla_total_size() to account for the complete attribute.

Fixes: 2290aefa2e90 ("can: dev: Add support for limiting configured bitrate")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling0805@qq.com>
Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
Link: https://patch.msgid.link/tencent_D1C873B86B0E92011A264B0E196B911D5308@qq.com
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3924d490-baed-49dc-880a-6fd1163cf08d
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/can/dev/netlink.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/can/dev/netlink.c
+++ b/drivers/net/can/dev/netlink.c
@@ -827,7 +827,7 @@ static size_t can_get_size(const struct
 	if (priv->bitrate_const)				/* IFLA_CAN_BITRATE_CONST */
 		size += nla_total_size(sizeof(*priv->bitrate_const) *
 				       priv->bitrate_const_cnt);
-	size += sizeof(priv->bitrate_max);			/* IFLA_CAN_BITRATE_MAX */
+	size += nla_total_size(sizeof(priv->bitrate_max));	/* IFLA_CAN_BITRATE_MAX */
 	size += can_ctrlmode_ext_get_size();			/* IFLA_CAN_CTRLMODE_EXT */
 
 	size += can_data_bittiming_get_size(dev, &priv->fd,


