Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912351;
	b=FXsqQuHjpuo8KTwGzdHL/ovgWDAZ0fibnJOwMfg90S6KftsFnRnHnGhD21qbxxW+kzys
	 mAUrpH98lOTIrC2gNoDDUfgQ3kgrbhC4Id88grolsCxetQ6mEy+32ssUgEG1cJz2Q2dSP
	 5TPVtNZfKv2qe2Z/DHuzxf8uGph5zJ50KCS3/dG0ve0Vrz9f84qIAYAdtuMvpLKlHOJ6e
	 TsAbXbdC9IyglZB5XLWBdrAAhyKrOKulRYWZ0BZ6GhXK9vc6SSqGqv1aN44KJilGrcsJq
	 uOfGpme5PaIufd1F9wx4LNUki2UwK9eDwu5dp7JeSbK07a5/GldAm6BFLpJwnwTIqSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vda04a6YmuGDSW9bFliywSW2i0xVIrwqk3+DaNPTzvc=;
	b=GqIKFDRq9khnyYq8afMItnjqHVw6r9wHa/oSlLa4CArSynfqaG6Qcim/tT9yAh2OsjA0
	 wBmT8gQlFm6F3kNan81CNcC9lvEGh3E3mmPrnEAorC2jXqrvzcQ4ETzD6lThJL2qkzxlz
	 MkLGi8ZeggNDwS8ZtItf96j+MzSuwU7qLrY3fwvu5YW5JN4soEHCpLs4azuu9lm5OP9Di
	 ePp6fs+XM/hjByE0pWxq01iPMrrjZxqL61U++JoRR2TU/5EnbSlcg+oSkyVBD+D4ri/Fz
	 fGdDtnExi7v3UjcfsBwgvZtGwDmIu/vt9j81pqKMtnB0ofciMlWOkng9Jky+PP0nOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDO2i4Fs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55FA606A31A;
	Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UDO2i4Fs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442491F0092B;
	Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912350;
	bh=Vda04a6YmuGDSW9bFliywSW2i0xVIrwqk3+DaNPTzvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDO2i4FsHjgtI5ibXLAwZRiUC1dRxGsjrlOsPea3rsd/jfbLz7N8xP7DyC1z810PV
	 cp10334IdkY7pwwzboa9JgBDMI0W8k2NTg36JrATs+bQVmRBcamj6iAzZ0j/ayqwaI
	 b9G8STfC21APIebK66gC+zRAZdRw9+gx9le8JOTs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 284/588] nvmet: use scnprintf() in the passthru device_path show
Date: Thu, 10 Dec 2026 14:35:56 +0100
Message-ID: <20261210134039.373889024@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit 24ceb59772a29ae70b5f0f23c4835f00310d1b41 ]

nvmet_passthru_device_path_show() returns the value of snprintf(),
which is the length the output would have had. device_path keeps up
to 4095 bytes, and for such a path the string plus newline does not
fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
configfs then hands all 4096 bytes to userspace, so the read ends
with a NUL byte instead of the last character of the path.

Use scnprintf(), which returns the number of characters actually
stored. A path that does not fit now loses only its trailing newline.

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 4048b8abb3d2d..238ed3be69e9e 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -889,9 +889,9 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 	ssize_t ret;
 
 	mutex_lock(&subsys->lock);
-	ret = snprintf(page, PAGE_SIZE, "%s\n",
-		       subsys->passthru && subsys->passthru->ctrl_path ?
-		       subsys->passthru->ctrl_path : "");
+	ret = scnprintf(page, PAGE_SIZE, "%s\n",
+			subsys->passthru && subsys->passthru->ctrl_path ?
+			subsys->passthru->ctrl_path : "");
 	mutex_unlock(&subsys->lock);
 	return ret;
 }
-- 
2.53.0



