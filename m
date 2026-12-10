Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913987;
	b=QICgzkuBnZi22dUxbZ0TA+XJZiCYvLMEnPUzlr+djw3vUvKqtPLjwVOZg07cWOYG9z45
	 D5NU4nL2I5HjYfARIlZko3qR6FJvNLmjOxYwBfJ+WAYDWfz91mcEX241vMfjIKLWrftw/
	 J733I6V4jk2Q2P1M9nTF67XOIshCxR92BRDalMHZl+mWG948Qq07jMy9pWcliceacmcUq
	 e+ZFygu5i9bzqmIwmlopClhosL/9WAxEmggM/MF2V4MiSz85WObajZkjYSuskFR4VNPpy
	 4akOfZnQ/c8wEJfFRI+QV+YQyfh6NY1prlf6LByizULwrU7AWdfXWHrIe1YUyGOaXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XT3nofvqL2e7kEENx2fYZ0HEwYRAmyx+1vgOrOierGY=;
	b=LBUees0HJBORkdU+GCDJPQ7CKrBEwwyc60UW6QyqhpBln1eUchsHWic1z3WE6Qni9gIx
	 +BiX24qEw2fPNWLBOGGiEFCwppQXqY5R+FqsSRFnmJgAWgnmLLBXODx61lg1JlmUO435O
	 +vTzsVcNIXHXmLqFdKT4rSeOuMogmvH4I9t4gpLOIcYZAzElc6YYzxxZbb3P+gvblt7cM
	 iIG3bnfHgbEXMhILP0GfzUkryr5qLlz7VLQNEKdjxNTX66Etg3ZnuptN97UmC1CQ3N38Y
	 AQkH7E8q2pLISajuM5GJaOOuFvlVJcnDGFE9jB5++zLDVXcDS8ira+qTgZwrJuwJ9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfRpvgKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF951606A31A;
	Thu, 10 Dec 2026 14:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfRpvgKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DBF51F00936;
	Thu, 10 Dec 2026 14:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913987;
	bh=XT3nofvqL2e7kEENx2fYZ0HEwYRAmyx+1vgOrOierGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JfRpvgKCckD0cOueTNzVN5iZznKx8/Rg+2VMB2ZXNBYwr5oiDg15laQ8yLUBT93U9
	 6Ppr3ffLK6mxeceADD7p4K2cwdr7wJjCpX5XN/oVcaG49l8mwH5z32Uw7fC6HBt3js
	 WxrPoYoKW2dTO1QtR7KFeq4UXWD4ygy1S4ext81A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Easwar Hariharan <eahariha@linux.microsoft.com>,
	Keith Busch <kbusch@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Carlos Maiolino <cmaiolino@redhat.com>,
	Chris Mason <clm@fb.com>,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Maol <dlemoal@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Dick Kennedy <dick.kennedy@broadcom.com>,
	Dongsheng Yang <dongsheng.yang@easystack.cn>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <frank.li@nxp.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	James Bottomley <james.bottomley@HansenPartnership.com>,
	James Smart <james.smart@broadcom.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>,
	Julia Lawall <julia.lawall@inria.fr>,
	Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Niklas Cassel <cassel@kernel.org>,
	Oded Gabbay <ogabbay@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Sebastian Reichel <sre@kernel.org>,
	Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>,
	Takashi Iwai <tiwai@suse.com>,
	Takashi Iwai <tiwai@suse.de>,
	Xiubo Li <xiubli@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 108/592] nvme: convert timeouts to secs_to_jiffies()
Date: Thu, 10 Dec 2026 14:32:59 +0100
Message-ID: <20261210134035.136792537@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Easwar Hariharan <eahariha@linux.microsoft.com>

[ Upstream commit 6cf828d2fbebd41d26f8233624bab88e5afc323b ]

Commit b35108a51cf7 ("jiffies: Define secs_to_jiffies()") introduced
secs_to_jiffies().  As the value here is a multiple of 1000, use
secs_to_jiffies() instead of msecs_to_jiffies() to avoid the
multiplication

This is converted using scripts/coccinelle/misc/secs_to_jiffies.cocci with
the following Coccinelle rules:

@depends on patch@
expression E;
@@

-msecs_to_jiffies
+secs_to_jiffies
(E
- * \( 1000 \| MSEC_PER_SEC \)
)

Link: https://lkml.kernel.org/r/20250225-converge-secs-to-jiffies-part-two-v3-11-a43967e36c88@linux.microsoft.com
Signed-off-by: Easwar Hariharan <eahariha@linux.microsoft.com>
Acked-by: Keith Busch <kbusch@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>
Cc: Carlos Maiolino <cmaiolino@redhat.com>
Cc: Chris Mason <clm@fb.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Damien Le Maol <dlemoal@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>
Cc: David Sterba <dsterba@suse.com>
Cc: Dick Kennedy <dick.kennedy@broadcom.com>
Cc: Dongsheng Yang <dongsheng.yang@easystack.cn>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <frank.li@nxp.com>
Cc: Hans de Goede <hdegoede@redhat.com>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Ilya Dryomov <idryomov@gmail.com>
Cc: James Bottomley <james.bottomley@HansenPartnership.com>
Cc: James Smart <james.smart@broadcom.com>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: Julia Lawall <julia.lawall@inria.fr>
Cc: Kalesh Anakkur Purayil <kalesh-anakkur.purayil@broadcom.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Mark Brown <broonie@kernel.org>
Cc: "Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Nicolas Palix <nicolas.palix@imag.fr>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Oded Gabbay <ogabbay@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Selvin Thyparampil Xavier <selvin.xavier@broadcom.com>
Cc: Shawn Guo <shawnguo@kernel.org>
Cc: Shyam-sundar S-k <Shyam-sundar.S-k@amd.com>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Takashi Iwai <tiwai@suse.de>
Cc: Xiubo Li <xiubli@redhat.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4a5aeebf1a00 ("nvme: avoid wrapping admin_timeout and io_timeout")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 033225df1a215..f73e42bfae9de 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4511,11 +4511,9 @@ static void nvme_fw_act_work(struct work_struct *work)
 	nvme_auth_stop(ctrl);
 
 	if (ctrl->mtfa)
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(ctrl->mtfa * 100);
+		fw_act_timeout = jiffies + msecs_to_jiffies(ctrl->mtfa * 100);
 	else
-		fw_act_timeout = jiffies +
-				msecs_to_jiffies(admin_timeout * 1000);
+		fw_act_timeout = jiffies + secs_to_jiffies(admin_timeout);
 
 	nvme_quiesce_io_queues(ctrl);
 	while (nvme_ctrl_pp_status(ctrl)) {
-- 
2.53.0



