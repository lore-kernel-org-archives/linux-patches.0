Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443574;
	b=1WTfiaFZ+XZp7Zq89mQ9KSV88dKiXkzuj8H6dKR6a9+OcQom4Z3fuJXObyrV13NaR7MB
	 hXpxd4l8mNXWH0U7/a4Vdx4aTp0eYrseduL8+KEkp3ojPX1cUHJwfOsGxLZFSzki48nzf
	 BM3h+RbXq6YMcJ4mimFJBbyHWFVnY4toIgkv5GrOPcitYxqagPSGzmdCs+cvivdrcLF82
	 Q1Ru+CxIdbgzCkax8cBQjiBe9YtbSjipfO0HOUiuBaN3mE1yfwGVQF578qJagT9kQ8gAx
	 SpZlTyYprx1DlQ0aFc/Ia3n/WW76wdlERvgpQION7CQWmlyXc/BZzwtsvL1cUnkXkNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tj2DiAZ7wXIefrrxf0lTgbHiZOTG/NqefhlJ0taN6WE=;
	b=nHhNDsS9rSD1etZHjXIpP77nsSrCuGXZCkG8L+qMp2d4TY1I2ENAlVudWlNvBGxlUrII
	 5xw5hkyLdvuDY9FKtzOJd52NTdz2zrUWf7wkgL7m74CpdHdDReKk3h4oqCpbXBlvO+fmv
	 NMPervUSqBAPLZCn6kg98+KMAJ1DpPJFqEDUEYahUZwOAlyJ3OdyDrhb0w/D8rCi+a0fZ
	 Iy3RzK1Ojkc3CnrzC+iYQ6AuanpMN5FsGxeLQx5MgP6NaD4tjBRV3+yH3bMz6xsWP+LfD
	 N9UYKJm9MjVddaWVsaiGndecw8L1nVPx0B5n92+jZG/95fTNNjL2WDXOllUtwg2osyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RxNNQbby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C69606A320;
	Wed, 16 Dec 2026 17:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RxNNQbby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCE91F00936;
	Wed, 16 Dec 2026 17:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443574;
	bh=Tj2DiAZ7wXIefrrxf0lTgbHiZOTG/NqefhlJ0taN6WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RxNNQbbyzcq85Dfm2Zg0swmUS4ga/ZqOXddvj8o9tTr9ENL8bTV5JLCudfTCY/FE3
	 /xIAg3gvhFXG45qRhAPCKDYhKOUpZ6tWw5E+ETiKbhEUmLzk7NjTQhC/3endXIzVBA
	 UFx8BDrStQpsXXN6cpVI2ZXHmFNKHEz44ksGvVqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 433/631] drm/amdkfd: test copy_from_user() directly in kfd_criu_restore_svm()
Date: Wed, 16 Dec 2026 15:50:09 +0100
Message-ID: <20261216145305.500931601@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Perry Yuan <perry.yuan@amd.com>

commit 78d6ce3c0ddd98fb2c96f7319a21ac9cdd82be26 upstream.

copy_from_user() returns the number of bytes not copied, not an errno.
kfd_criu_restore_svm() stored that count in ret before overwriting it
with -EFAULT. Test the return value directly so ret only ever holds an
error code.

v2:
- split the original patch into two, one change per patch (Yifan)

Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ac886aaae63ef5e57c71ffc0b4177e1b09dd2b43)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -4014,9 +4014,8 @@ int kfd_criu_restore_svm(struct kfd_proc
 		return -ENOMEM;
 	}
 
-	ret = copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
-			     svm_priv_data_size);
-	if (ret) {
+	if (copy_from_user(&criu_svm_md->data, user_priv_ptr + *priv_data_offset,
+			   svm_priv_data_size)) {
 		ret = -EFAULT;
 		goto exit;
 	}


