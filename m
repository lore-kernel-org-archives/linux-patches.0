Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917611;
	b=TZG+lc+pjixwhyAMyR7O1HnB7kqLwf5beE+jTiTudHOOd0JhHZaOW9lzNzDpyZb+L+nJ
	 8QzWgzCgG9b7kGCHca1Re8L4gAQOawoCS2sYXZQGonG9V7M+MIKo3RRYenqtvaYwOsH2O
	 p99IvUZaZs1Wk7yNdDP5C8QSeBKq/xKdxxcr1nwpDpfgm4NX3E1i5PDbw0G7XlZDQpqOz
	 IvxEBiEFWB6IAQ3DLhEaCpOeTTscN3FbkHXKxaPex9RPbifT8aluj8nk5vtkfG5mP2tZC
	 kokghqB8v4IFQPmyAYHvNKXMYP3nXYgbW8asZyBvVgCqfKC8DGCAHL3qOJ+HCETLhtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sa/rQPRJ14fNifb8TBIcKWZM5nRzwayvcNF/uafdtMw=;
	b=0aK6eeQaoSX9wgFcnCLdapbz+BqcKCac+U9k77YjYqQ2oBSpp9ItWdGCJvPOeK+ZlsxS
	 zCiTtMjt/jbvH8uuqiiws5h2C3rG4YB21Npj9YwRqoQ4rB5sID6CO+gKOnn12jaq9xkBr
	 OKXmtdjGn64lkRg8CfEMqiw4OIvQ3qNBYzBgDay/947ZEK7W26qrWodFUY1QjVlH5vNW0
	 JEct1Y5HLJ6ZgW1bJgOrqTi5/EdLLuzAZx9NE71ljS+0S9RHMhDXCh9Qx3y4dHkwKJoVN
	 93VjXFpfdGkLy0nQ1sQbuDKz/4flN5gJD6MqdywQC9Ztviio8OCxcBs2FdAK6lAcesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pTEsh/a7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6751B606A31D;
	Thu, 10 Dec 2026 15:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pTEsh/a7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0901F00A10;
	Thu, 10 Dec 2026 15:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917611;
	bh=Sa/rQPRJ14fNifb8TBIcKWZM5nRzwayvcNF/uafdtMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pTEsh/a7KmgYsVQ3TpdMtatopNEoHXOcekWeKicPOJ3a68FobjQdGJkPYjo2h3z5U
	 p2G3QWVKQPwCetfTUJjdDc971UQ+Y7W+vkPUGEj2UoonPKUQHV2vlfYi6oXBjRGwWe
	 aZKNjOoVGHUUU7pFdoxpofyGkodWTUyXm7EBUxHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Laurence Oberman <loberman@redhat.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 291/443] scsi: ch: Remove the minor from ch_index_idr after device_destroy()
Date: Thu, 10 Dec 2026 14:38:14 +0100
Message-ID: <20261210134027.844731043@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Changyul Lee <lcy8047@gmail.com>

[ Upstream commit 9f9e0b1e5399045982788a954d3461de894e40c7 ]

ch_remove() removes the minor from ch_index_idr before device_destroy()
removes the "sch<N>" device. A changer probed in between can get the same
minor, and its device_create() fails:

  sysfs: cannot create duplicate filename '/class/scsi_changer/sch0'
  ...
  ch 1:0:0:0: ch0: device_create failed

The new changer is then not attached.

Replace the IDR entry with NULL instead, so that ch_open() still fails with
-ENXIO for the changer being removed, and remove the minor after
device_destroy().

Fixes: da707c54c342 ("[SCSI] ch: fix device minor number management bug")
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Link: https://patch.msgid.link/20261109160651.986356-1-lcy8047@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Adapted the hunk to this tree's ch_remove(struct device *dev) signature and device_destroy(ch_sysfs_class, ...) pointer-style call, leaving the added idr_replace/idr_remove lines unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/ch.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/ch.c b/drivers/scsi/ch.c
index fa0317402ba4e..eb97f795b9842 100644
--- a/drivers/scsi/ch.c
+++ b/drivers/scsi/ch.c
@@ -950,11 +950,15 @@ static int ch_remove(struct device *dev)
 	scsi_changer *ch = dev_get_drvdata(dev);
 
 	spin_lock(&ch_index_lock);
-	idr_remove(&ch_index_idr, ch->minor);
+	idr_replace(&ch_index_idr, NULL, ch->minor);
 	dev_set_drvdata(dev, NULL);
 	spin_unlock(&ch_index_lock);
 
 	device_destroy(ch_sysfs_class, MKDEV(SCSI_CHANGER_MAJOR,ch->minor));
+
+	spin_lock(&ch_index_lock);
+	idr_remove(&ch_index_idr, ch->minor);
+	spin_unlock(&ch_index_lock);
 	scsi_device_put(ch->device);
 	kref_put(&ch->ref, ch_destroy);
 	return 0;
-- 
2.53.0



