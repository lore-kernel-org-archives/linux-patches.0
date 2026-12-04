Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388178;
	b=A6dtu37hwfSptU/ZvDP9o7sioXrvB3Xujt8U736JM3QHURunjqJLpoH70RO2Z6yo0g8K
	 SeXhTB+mdrKIykudSrUHUb+ArJuVsPbx9oF9TyYIaLH0UkCeuOwZA0ZaJ6ojmR9Kzr9gR
	 jnMkd+Ym4iD13lMYfFhUfWTajacWb3fnobkeNM1ZfaZXrTSbnPM4GgcqGiVJFL4KP6BoP
	 ewRsYmnxDYHUrqBFkkWH7BsgiPKYvrfjfP9JmcfuDEuiZNwmhS1HoL3MGaW99+3NJ8PR5
	 Fq9RUHfdUTpr1/UgqGyER2p1hR0BrtYTDow7/MR4hnYgviQ6gTw+90Di4/VLtfkUqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Eu8H3FRRD9v20i3SW3gQ+Agzl8ecv0NEInFTymfPNE=;
	b=YyKbPM4TKgYjwzmA1739FgLh7kSTLbteYqL898iYzfmHLoQRclZ+lFnO+LChglfF8ysp
	 l1LFP80Q7cr+BakA0JPzXHcjQn/dTE9YGCsvCHcxW276jsTajhXijlxshSZvxip0T5J24
	 yJo2ca173w6//WlfTKkwoB7sqqNAcjkxi+ZlpdtH1uNyOKmS6Om82+JusJadffzpzK68r
	 fEwH1c/wlLBxq6OXl+QgTtcgJZ5Ooq8cZIraIzmA/oq9UzCEaxF51e8AqZmpCPb4pLlok
	 QBSwpSb+x+PDt4S+fxvg2nZQGMdFKxOKeOx5FYfw34RAkvQDUlmvr1WkIlWxt82Sa/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrPhR4Fd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885CC606A322;
	Fri,  4 Dec 2026 12:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IrPhR4Fd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F2A1F00897;
	Fri,  4 Dec 2026 12:42:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388178;
	bh=7Eu8H3FRRD9v20i3SW3gQ+Agzl8ecv0NEInFTymfPNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IrPhR4FduVAZ+uoxdDa/m0om+BJc4KiWxF/UD9MCqmRXi6vYLoZN7ZbFK2nMBNAvj
	 iSh4S8E0ahaoO6ILE3fPNlRRIGSqma95cOIaf09qqUla/biPrxHwBzGBaDSSSGv6hF
	 ENzbRDKzCYh9GXqKgdihzvg3Pnhg+SK+0OUjp07o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyungjung Joo <jhj140711@gmail.com>,
	HyeongJun An <sammiee5311@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 0514/1059] fs/adfs: bound directory entry name length in adfs_fplus_getnext()
Date: Fri,  4 Dec 2026 19:00:45 +0900
Message-ID: <20261204100657.556048548@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: HyeongJun An <sammiee5311@gmail.com>

commit ebf5025b0d989f95542fc9da899b7de2fec499f2 upstream.

adfs_fplus_getnext() reads the per-entry name length bigdirobnamelen
straight from the on-disk big directory and passes it to
adfs_dir_copyfrom() as the copy length into obj->name[], a fixed
ADFS_MAX_NAME_LEN (260) byte buffer.  adfs_dir_copyfrom() only bounds
the copy against the number of directory buffers, not the size of the
destination, so a crafted image with bigdirobnamelen larger than the
buffer overflows the stack-allocated object_info::name that
adfs_fplus_iterate() passes in.

adfs_object_fixup() may additionally append a four byte ",xyz" filetype
suffix, so the accepted length must also leave room for that.

The old-style directory parser (dir_f.c) already clamps names to
ADFS_F_NAME_LEN, and adfs_fplus_validate_header() validates the header
name fields, but the per-entry name length in the big directory format
was never checked.  Reject over-long entries, using -EIO as elsewhere
in this file for a corrupt big directory.

Reported-by: Hyungjung Joo <jhj140711@gmail.com>
Closes: https://lore.kernel.org/all/CAP_j_b9BqyQrk3D5nj6RSa=eGcs2HkRYsWc3WdXeXp9O3=z4nQ@mail.gmail.com/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
Link: https://patch.msgid.link/20260715115231.1585166-1-sammiee5311@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/adfs/dir_fplus.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/adfs/dir_fplus.c
+++ b/fs/adfs/dir_fplus.c
@@ -192,6 +192,8 @@ adfs_fplus_getnext(struct adfs_dir *dir,
 	obj->indaddr  = le32_to_cpu(bde.bigdirindaddr);
 	obj->attr     = le32_to_cpu(bde.bigdirattr);
 	obj->name_len = le32_to_cpu(bde.bigdirobnamelen);
+	if (obj->name_len > ADFS_MAX_NAME_LEN - 4)	/* leave room for ,xyz suffix */
+		return -EIO;
 
 	offset = adfs_fplus_offset(h, le32_to_cpu(h->bigdirentries));
 	offset += le32_to_cpu(bde.bigdirobnameptr);


