Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869206;
	b=088jY7OFaBewvSyhi+Ryqer/0VsJSz0lG+Muj4WS3LQz4gbI4nX+U8aayG8G9vnSeagf
	 f2Gmnq8ftiL69rX9IeHOvCZHRwcNiTeHMBRZFODx0Ga5/nAygv7Tz4j5yrC/WA/Vbs0zw
	 i1ItXI6DO8A9R4Xr1gIGaWoL2NMsZcLqVkyczG0X2cgmefH7hWAi9NUyvQKbCJdTXNzUB
	 uuXjYx/SQTbeDjWwvuBN77YoiwxWldHZmLFtaERlM4+m40PRrxi2w4VD8Kqb4QVca3CK8
	 xT0mvKir/Vfky5bQiPc9gnfIg21w7Tx1lyDMinlEff7+22lKp2ReBIOClVDST9hmO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lmbPPI2fSCd+Jexs9VC/T5h4b7mZ6aPTTQWklVRM6o0=;
	b=3J7snB6okqPVx4e4N7pvffotM6X7UtAGYNui5zKDLSh4pGTHBOqkT8jLX9DGuYFf5rHl
	 hDDEcd3KYo9fDoXarsbiUNcOwfRvfJ2ju8+KBTOrlSLg2IxngSYjMuPPdDSR/eiOAsn2n
	 +q/+uXi3bFnYR4PIylivBPKLqYDTbX1N8qsFK+MaL0U6XSAT6ISELobYgMLDTpG6b86c5
	 nA6wPFVSdOsURGCN602G4DyouVJ2OK+VTmORvqP68MgzWmmFMYLlMPjvcXgbf0qXH8mff
	 muU4k3If1hK5/t9dIyGlKrIhXVy3zA92TsqXIsYdlZRlvC/YczW4ZaoWBaUp2Jx5auQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9rv52EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DCA606A31A;
	Mon, 21 Dec 2026 16:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9rv52EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92AAF1F000D9;
	Mon, 21 Dec 2026 16:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869206;
	bh=lmbPPI2fSCd+Jexs9VC/T5h4b7mZ6aPTTQWklVRM6o0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M9rv52EKSlUz4yQUWDLGyMnKLHjThyVSH2UFioetnYLJ1wFN6QkNSmjrXGPyvjuXI
	 ggJwiqUd79VZpQnAfiu4UH0rY0IEsYhagZqTn0JV3/6fKHXNKPqKhpIGT0WAC1j7iN
	 O5RYma0DkK9Xw1kKD1pt5E4TBzBv5vmMb4WrTrdY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gleb Chesnokov <gleb.chesnokov@scst.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 303/359] block: drop the claim on a rejected write open by path
Date: Mon, 21 Dec 2026 16:53:23 +0100
Message-ID: <20261221155113.078999533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Gleb Chesnokov <gleb.chesnokov@scst.dev>

[ Upstream commit 9645b27aa1f24d7448a20e5512c46bfcb88da0c0 ]

bdev_file_open_by_path() checks whether the device is read-only after
bdev_file_open_by_dev() has already claimed it for the caller's holder.
On this error path, fput() can defer ->release() until after the caller
gets -EACCES. A different holder can still get -EBUSY, and the block
layer can still call ->mark_dead() after the caller has freed its holder
state. The caller receives no file with which to release the claim.

Use bdev_fput() to drop the claim acquired by this open before returning
-EACCES. The final file release can still be deferred.

Fixes: f3a608827d1f ("bdev: open block device as files")
Signed-off-by: Gleb Chesnokov <gleb.chesnokov@scst.dev>
Link: https://patch.msgid.link/b520c362-c26f-4796-847e-b982383582b0@scst.dev
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/bdev.c b/block/bdev.c
index c9a3d7832c42a..897445caa28f1 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1127,7 +1127,7 @@ struct file *bdev_file_open_by_path(const char *path, blk_mode_t mode,
 	file = bdev_file_open_by_dev(dev, mode, holder, hops);
 	if (!IS_ERR(file) && (mode & BLK_OPEN_WRITE)) {
 		if (bdev_read_only(file_bdev(file))) {
-			fput(file);
+			bdev_fput(file);
 			file = ERR_PTR(-EACCES);
 		}
 	}
-- 
2.53.0



