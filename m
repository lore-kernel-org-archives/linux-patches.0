Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438277;
	b=XUkOJDmYm0gMW1K9MLLNNGx7+oVA1kiC83X5YTpnCD4wLk4N9S/Ld9aJvgzH+J7xpxDW
	 0COtbVMBsrzzX4XqTI1ATi7q3k7DU19vz3/6exPDItTeO6+pAop1VWY4IGiB1H81aiuq3
	 JuOgKXkZVg8bdWCFFCy0gyY6SsdgcpBogyq/3AYxLbGDHrrkMwc7mKTXIEU0tnufLRyTc
	 6seMBTRr95OeoaytktI01Dgk6UsaydU1kuHwoY4pAUh4/JzfmHs2BQ1dTzrD/2ggR/077
	 1XZR7GtI5erCMTf+FbIKBD00oy/ZJFcSkAe/vVsrjRTIg02KVDbh4VeV2ci4FtdVenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uuvtDMPW2hcxovR8aGmS8+fLXJPw3S+idaiL6bZByos=;
	b=EDWjAiUblBjLwkNPwsOm5gJcXCcPU4OjYiJKihcCbFUAY7/8zNqWXcI4no6MRcACU4MZ
	 GW9SNFJDu8LbZTt1yJeo4VN8YhiMlHTr0FbHRpzKOnEjdsbsGNUPgb2vqBLVZeQxSQFSC
	 pywOZxOmo7vxaQJaDGbATMx5hPZZg9719YH96w/pg6hIRjuXdIUCiX7JqUnJYP1pf8R2E
	 nwve0aK2G2dZ/tD1JiYhHJ2QZ2xRgCCv4P9lprLXcJE5EPs5MOIVGVDtm+1VuzKYEwskC
	 89qx2vQSrhgrhDyqJaMbKr0SRn5Y6CcL/7zqAD+fYR3dt5lgwCeIjkF4kZoPPNhXrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J81yOZhO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F4606A320;
	Wed, 16 Dec 2026 16:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J81yOZhO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8511F01562;
	Wed, 16 Dec 2026 16:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438277;
	bh=uuvtDMPW2hcxovR8aGmS8+fLXJPw3S+idaiL6bZByos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J81yOZhO/n4Y/pUZLoSvDWtj5k/ywWjj1iCWRaT0izyF9hzVgSkJrFSIBFPxp0BjD
	 55KZQcTeNVqOXD9WzszzZTVjZJEAvkwIu6kzh7NYhuHqHZtIHQ0BzO4L0YzoZdO6XT
	 C1uzOGMSWM488shzaZHwcZy+3d3R0mpeHWK2Hja8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Akiva Goldberger <agoldberger@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 285/986] net/mlx5: IFC, enlarge active_port field to support 8 port LAG
Date: Wed, 16 Dec 2026 15:42:24 +0100
Message-ID: <20261216145336.175902619@linuxfoundation.org>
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

From: Shay Drory <shayd@nvidia.com>

[ Upstream commit a2239d5dbbda3a61b6323df8836f605921a29f7f ]

active_port is a bitmask with a bit per LAG port. The cited commit
enabled 8 port LAG, but active_port remained 4 bits wide.

Enlarge active_port to 8 bits, as defined in the PRM.

Fixes: e0e6adfe8c20 ("net/mlx5: Enable 8 ports LAG")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261112182940.3655773-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mlx5/mlx5_ifc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/mlx5/mlx5_ifc.h b/include/linux/mlx5/mlx5_ifc.h
index 0250fdbe082c0..458f2fdb8bdb0 100644
--- a/include/linux/mlx5/mlx5_ifc.h
+++ b/include/linux/mlx5/mlx5_ifc.h
@@ -12191,8 +12191,8 @@ struct mlx5_ifc_lagc_bits {
 	u8         reserved_at_18[0x5];
 	u8         lag_state[0x3];
 
-	u8         reserved_at_20[0xc];
-	u8         active_port[0x4];
+	u8         reserved_at_20[0x8];
+	u8         active_port[0x8];
 	u8         reserved_at_30[0x4];
 	u8         tx_remap_affinity_2[0x4];
 	u8         reserved_at_38[0x4];
-- 
2.53.0



