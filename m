Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910544;
	b=i9ZTRnI/hHz9E5rT8rIC4IKpEXfpWRBDEY7YLWgM2sGTiOBQqN0NGqlsH6KncCvRk493
	 ra2sfLxBethoL2kgGejd0jsfuMG1VSEBwb6PsTcwOa+vxOOsARUFcWxLHpL0Ng3UTD4b1
	 hPpxG0HPnDV0OHBTb/IAveHv7GSeZaJKoo1WfM6Uh1DjwhLJcc6X35U1bmJ4WZOMQV+Vp
	 Mcggu3zKWOY0STWTQ8eBKjH01VBokYXskapEkJM3gvT7g58bI0MXkVFc43vWRoe9EA1J3
	 Z3xcMXCV0LRZAjs4sq1u3s5A7jsvxZikI6HUUVJvEXo043aW+3wjkN2Am4Oa4Koqjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bwtE1bf7B3Ix6TTc7iy3dpsb+D+LrsZ21KCgvftXovs=;
	b=B7K4ks0H8n3RRnz78chT/NmnKLwAXU/uo0Awx08vP93hKjgPbmVLi0+J8dOHP1hUlrcM
	 lD+WljoBeK4fSSEySBPvH+WrgHlu2534vtFUItd/ciPpqgU7KDmatfoGKkkQGGMQcpnyb
	 a8IcCnmr3dOCktZpa5OlOkwcWrcHnMwIWu/g9g7VAlteC2P4DtFXiGQ5KwYEV9t+UmsBq
	 1gAmjzFQJJl4zguIOvzW5dWGqXz6uvPpxa5xVcMBZquzJmnnss85rXv2NQXa+DcNLE5pi
	 9+hMhdX5TIIuZhCMtvSdu6FQWdjWUY6Kl6TUxR5Kx+zfG1CmnNXjmVBvBu+MCsHcpXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ALV3tTLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724ED606A31A;
	Thu, 10 Dec 2026 13:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ALV3tTLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723181F00936;
	Thu, 10 Dec 2026 13:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910544;
	bh=bwtE1bf7B3Ix6TTc7iy3dpsb+D+LrsZ21KCgvftXovs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ALV3tTLrwLfvuixGpXrZYu0uTvHgHoritPs4gLc4BzJTSh5+mOatv27M8NwiNlTKW
	 +JPzszQhO8rvb9LLY9sfUVhwe0OgogQOqj1KV4S+4oJ1oGHVkgXblqGBUnTXqWGKHn
	 kOsEJBV6FVnW207Fxb1pu793trb5ONHdszVOmaW0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 7.3 149/509] ntfs: limit MFT mirror comparisons to system records
Date: Thu, 10 Dec 2026 14:34:56 +0100
Message-ID: <20261210134027.318463823@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Baolin Liu <liubaolin@kylinos.cn>

commit f8b648c1ace89bb784febaf09cf2d59cc167f840 upstream.

Windows 10 can leave $MFTMirr records from record 16 onwards stale on
volumes with large clusters. Comparing them can falsely report
corruption.

Commit 749357bd48c1 ("ntfs: mount hibernated volumes read-only regardless
of errors=") made these mismatches force a read-only mount even with
errors=continue.

Limit the record checks and comparison to the first 16 records within
the mirror, following ntfs-3g. Keep reading the full mirror for runlist
mapping and location checks, and leave mirror writeback unchanged.

Fixes: 2beaa98b46c4 ("ntfs: restore $MFT mirror contents check")
Cc: stable@vger.kernel.org
Link: https://github.com/tuxera/ntfs-3g/commit/85e208176ffd16ce9a51a9f534b194f0ebbde6e3
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ntfs/super.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -1173,6 +1173,14 @@ static bool check_mft_mirror(struct ntfs
 			++index;
 		}
 
+		/*
+		 * Windows 10 may leave mirror records beyond the system files
+		 * stale.  Read the full mirror to map its runlist, but only
+		 * compare the system records, as ntfs-3g does.
+		 */
+		if (i >= FILE_first_user)
+			goto next_record;
+
 		/* Do not check the record if it is not in use. */
 		if (((struct mft_record *)kmft)->flags & MFT_RECORD_IN_USE) {
 			/* Make sure the record is ok. */
@@ -1216,6 +1224,7 @@ mft_unmap_out:
 				   i);
 			goto mm_unmap_out;
 		}
+next_record:
 		kmft += vol->mft_record_size;
 		kmirr += vol->mft_record_size;
 	} while (++i < vol->mftmirr_size);


