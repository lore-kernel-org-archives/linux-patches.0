Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868498;
	b=OuvvHowcz4BBGoCS/QG4+TMZ9v3tMYAW87b90BmBbXnIyMe6ttBQelEM89r9RSxTUAx8
	 HDpwT7UDpZQt7AymMNi+ukWM5xD/5YlOEIiqON8HHSZb04p1eOPlsGAJTSjNZz6Q3F7Cn
	 AgsbnJ5Bj7Zfy89YCtyp6hWtfc6V3m3FK6JdYzwB4gLc7g6Nc7G5gyduE5VDUuo26ZECX
	 9t+cfzvcBvveB9Ozmm46Szw+DwoTg/m49wE+NbQd6lPnASm0oprUITeVqChn3EpWMQzWJ
	 A/2KnOqpzH+jwoP85TJcQNzaC5fIeMSPwe3gdjfx6MAAd/jwB03jjsZAHOKcnVbcjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3PRK8tOqJNIyTwJaJyyA87wuWoeV9wuR96dgkHpaG8=;
	b=fjjdCp0AFQPMFmqYhE5r/aNF9/pzvICXphlv09jVWWssASY8UIxIGR5PPIsVBsGrJDnD
	 E/ABlVpRHvu6j8X0FB37CAEJTAJWaoK0txmH8r9Otsy5FzFmLJ9yxltnwDM4yHPEoWevp
	 jCr9YWeoJ0W649dg2FpXybAqTcWK6mcqUe5OnisZJJk6BuYc1PN/H/AlkHUJbUD+t7apa
	 6VwVk1NSY6BDizQakyVBEhU6APk3wEk7KHzGb6o3DPHQacB5ue+SmNnWAGfYW/UEBUmOO
	 F6lku8ZQR0QRSDgWwt2jx5+/WIFkcmMRMfUXgjQ4zTTvR0hRjLFKf1t0pISkxcIUTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NBkE6Lzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB34606A31A;
	Mon, 21 Dec 2026 15:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NBkE6Lzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCE11F000D9;
	Mon, 21 Dec 2026 15:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868498;
	bh=H3PRK8tOqJNIyTwJaJyyA87wuWoeV9wuR96dgkHpaG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NBkE6LztqPWLu88pRAb1FZLmctRXt76EjGFZUjIQnraEEMhDp4PiznszVIuMmwRmb
	 c7xlfpe8AN5WVViTi5BY9memmCG67taFnhodYIMeaK0EgkCtZZz25inta6UqqxBSZu
	 KXbWJziWP+JIrlsHnptYNhbLw73V0sYN4bebLE8Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marcin Mennemann <marcin@mennemann.net>,
	Senjin <senjin@hatchling.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 021/359] fs/ntfs3: fix SEEK_DATA/SEEK_HOLE for WOF compressed and dedup files
Date: Mon, 21 Dec 2026 16:48:41 +0100
Message-ID: <20261221155106.501018887@linuxfoundation.org>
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

From: Marcin Mennemann <marcin@mennemann.net>

commit 7439320e04f3e63ff93b69ae462c96056142b40e upstream.

Since commit c61326967728 ("fs/ntfs3: implement llseek
SEEK_DATA/SEEK_HOLE by scanning data runs"), ntfs_llseek() finds data
and holes by scanning the runs of the unnamed $DATA attribute.

This breaks WOF compressed files. Their data is stored in the
WofCompressedData stream and the unnamed stream is completely sparse,
so SEEK_DATA returns -ENXIO and the whole file looks like a hole.
Deduplicated files keep their data outside the unnamed stream as well.

cp from coreutils uses SEEK_DATA for these files and silently creates a
file full of zeros.

Fix this by using generic_file_llseek_size() for files with
NI_FLAG_COMPRESSED_MASK or NI_FLAG_DEDUPLICATED set, like before the
commit above.

Fixes: c61326967728 ("fs/ntfs3: implement llseek SEEK_DATA/SEEK_HOLE by scanning data runs")
Cc: stable@vger.kernel.org
Signed-off-by: Marcin Mennemann <marcin@mennemann.net>
Link: https://patch.msgid.link/20261005223318.19303-1-marcin@mennemann.net
Closes: https://lore.kernel.org/43983966-5807-4267-a81d-02e9fea2d7fc@leemhuis.info
Tested-by: Senjin <senjin@hatchling.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ntfs3/file.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1557,7 +1557,9 @@ static loff_t ntfs_llseek(struct file *f
 	loff_t maxbytes = ntfs_get_maxbytes(ni);
 	loff_t ret;
 
-	if (whence != SEEK_DATA && whence != SEEK_HOLE) {
+	if ((whence != SEEK_DATA && whence != SEEK_HOLE) ||
+	    /* Data of WOF and dedup files is not in the unnamed stream. */
+	    (ni->ni_flags & (NI_FLAG_COMPRESSED_MASK | NI_FLAG_DEDUPLICATED))) {
 		ret = generic_file_llseek_size(file, offset, whence, maxbytes,
 					       i_size_read(inode));
 	} else if ((unsigned long long)offset >= i_size_read(inode)) {


