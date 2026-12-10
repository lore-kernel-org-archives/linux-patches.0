Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912444;
	b=msjOhO6dLkIppRMG2aYdP864T0IEGi02U9UDsVYu4d7Dq2xTvIR3FdnFwDE6B5O3bU5X
	 SetFHpJwHAzPi1R+BGw16GgTpcVAMeAM5jkKTVnqDkSbU1/S/FD5IFMZ7aUfv5gA0cnp5
	 djs8z7f25cQ66jGWK2XsF42E6mOPL6aBk9dSPIX2OSpsw1V9mEvZQ6KYh6P8pL9PWgs98
	 EcaBbIJm2yxOV+/8aIS5NhTa5sJjHLZVFeOIMrKY22g1zpdcZcMfQlzYboaZ0JDNQ2cBi
	 Yzar0pwREOo4nDNPDLdlEaWITvd0hTmvTf1bvZQMYpcMa+RpLnoMaSOPsqMniuSt++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1S8Xb8eN5DQqgdrI76afo8HJH0NoPruOyNmc4/lkYac=;
	b=FofnWnpNEVnZz5M4Yms+jAqWtTHVznQ9wDMG5M+Ky8zFI967jDN1gRWcAzrXJeqsjvaD
	 9LGZftJlVX5HL3jQsRdhE+6OeHKtlus96et0pOY2/S+6+d+ZxRZ4mowyfOIQOF0NG6o1B
	 korSOsOWaezm4jbWnCjbcuw9PhqKAV0u7JJnscU4Z9Kd5pmVJp7g8eKhPQZXiv/eSK1ai
	 Opb7l23vKylyWDhE6GxsLU2OcY7NwrJsK5VGY/NyPzngaiztCt5JrSUBm/Uaic78k8x+D
	 3xHwa4OmKPxM48fHYivwUz49rDvVO8pV/mMyXMUVYTeIq4ursosUdY2G3ghXaJnI5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dbhdosGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00EB606A325;
	Thu, 10 Dec 2026 14:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dbhdosGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC591F00936;
	Thu, 10 Dec 2026 14:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912443;
	bh=1S8Xb8eN5DQqgdrI76afo8HJH0NoPruOyNmc4/lkYac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbhdosGw2Sr6CVyQhExlOEWG0Z9jG4/XriWuO34c8UUHj5la9ComV+Yj+5tXRp+ct
	 8fb3VDFOzYc0H+V78xVeMrgDw63IwScLptxiTGrccngwfsj1r8//nX24x+EGdRF8gW
	 bwYrVI41wMSuhhxMbIFNWP+mFl1Zz9f/L3/HMt5E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Srh P." <sprystaiko@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 317/588] firewire: core: fix use-after-free in build_tree() error path
Date: Thu, 10 Dec 2026 14:36:29 +0100
Message-ID: <20261210134040.159626730@linuxfoundation.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e ]

The error path of build_tree() calls free_fw_node() from inside
for_each_fw_node(). free_fw_node() calls kfree() while for_each_fw_node()
is still iterating over the nodes. This results in a use-after-free when
for_each_fw_node() accesses the freed node after the callback returns.

Instead of kfree(), drop the reference acquired by fw_node_create() with
fw_node_put(). This allows the final fw_node_put() in for_each_fw_node()
to release the node safely.

Fixes: 05bfb1327dc5 ("firewire: core: fix memory leak in error path of build_tree()")
Reported-by: Srh P. <sprystaiko@gmail.com>
Suggested-by: Srh P. <sprystaiko@gmail.com>
Link: https://patch.msgid.link/20261205063309.57838-1-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firewire/core-topology.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index 14eb8e3f84c84..e8e226f75a992 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -96,7 +96,7 @@ static void for_each_fw_node(struct fw_card *card, struct fw_node *root,
 
 static void free_fw_node(struct fw_card *card, struct fw_node *node, struct fw_node *parent)
 {
-	kfree(node);
+	fw_node_put(node);
 }
 
 /*
-- 
2.53.0



