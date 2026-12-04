Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380016;
	b=P88QfdqcsWSnrrYx3iwfnC0wEaR8b6ZD3VSTu2MPRn+WyVwEocjrJ49s6CXgtOMIf7HU
	 mLovHNCYusalJONMrNz4p9kA3k3HI0FScgndGU+RLoAgac9b+2q9+I0/Bpcq5egkxfo/R
	 cRnQ1qoXwFvL2e4LtiCIDc9sryqr4p+nZijvBv9hKr2zv9Lw6JB0EDbYNKRsYd30c+Bjk
	 ACsVT+zW0BBJGh6TnT/lK/1Eso0lQarOdDNanBNe1ZXx0WndCx6TWuFpRHwKwN8qal7bz
	 GTHjB7eUbtzzeI+n3i3A7JQ1KHvtuK1vHYbrFgoVt6DUH4yKOJutVZsYIeJJihcLhRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DnJ9bLIUipCTImJpk6ISpa7TKQJf47wusLiBylIV0hE=;
	b=jVsKEkZvxvgqyfnxHkT/gvka6KN06MyDtKGvA6MhhSDIz+DL4OEYrc5crZuax+gxrsgF
	 pyraIjlg0QX26LldYIm76s/ZdgXF+9GF+/3caQNiFUjmK76LgjJ0Muk0+KgCdbAGhn0wP
	 /GMRy0lLgI1gGPa6DhUkW2K5c+95yDwn/e6xztur9l/tP1ZPlMfnyCRRm5PA364G3uSFD
	 OX/RWjvJG7+jT17x0/2e3cHDwVYTBNluliBW9HRSYv2oEYtjKtwQtkzF4THxO8Jv+WiRS
	 2S3Kw8XR9yIaP/yiR+zKMTBg7oUYGM/gTaCMZonhVsQK6KbDZP83iOdNeK3Z59IWppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p8ZF7e0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E68606A32F;
	Fri,  4 Dec 2026 10:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p8ZF7e0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE97B1F0092C;
	Fri,  4 Dec 2026 10:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380016;
	bh=DnJ9bLIUipCTImJpk6ISpa7TKQJf47wusLiBylIV0hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p8ZF7e0zHe6usWvsKMNJ849s2O3C1qCr6BKUj/4AAlpGrTVDS0z0lyedX3R+OLePQ
	 NQYur+i2SpoKov5iv9og4PP5t/3t6cbARAsZmy2n9y6QW9dUW9JXwKWhZReC0UJLyv
	 0j3+GrDDIddKRi5LqywOtZqDmkF4e3g3Jbyera4w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 060/742] firmware: arm_scmi: Free mailbox state on mapping failure
Date: Fri,  4 Dec 2026 18:58:44 +0900
Message-ID: <20261204100636.675220377@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit 38b6268eae651de1ca31c48b912a55ae3e706b94 ]

mailbox_chan_setup() allocates its private state from the SCMI base
device before mapping the shared-memory area. If mapping fails while
setting up an optional RX channel, the core ignores the RX failure and
keeps the base device bound, retaining that devres allocation.

Release the private mailbox state before returning the mapping error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fda9bcb5-8255-4157-bbf7-d720bbd86605
Fixes: 1ebc28e9357c ("firmware: arm_scmi: Introduce setup_shmem_iomap")
Link: https://patch.msgid.link/20261028153203.3305067-1-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/mailbox.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm_scmi/transports/mailbox.c b/drivers/firmware/arm_scmi/transports/mailbox.c
index 308736c3ead9c..237e04c1a0f43 100644
--- a/drivers/firmware/arm_scmi/transports/mailbox.c
+++ b/drivers/firmware/arm_scmi/transports/mailbox.c
@@ -201,8 +201,11 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 
 	smbox->shmem = core->shmem->setup_iomap(cinfo, dev, tx, NULL,
 						&smbox->io_ops);
-	if (IS_ERR(smbox->shmem))
-		return PTR_ERR(smbox->shmem);
+	if (IS_ERR(smbox->shmem)) {
+		ret = PTR_ERR(smbox->shmem);
+		devm_kfree(dev, smbox);
+		return ret;
+	}
 
 	cl = &smbox->cl;
 	cl->dev = cdev;
-- 
2.53.0



