Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436371;
	b=M6i/WXOMhLOeGFJkMyg2gewjrbkAEATC4d8fUZjZXxYIgPGGVPiF1wfbLY2fDFJLJqP6
	 59vI7j8pOuRZWZ6w4ClH0qUHtyQ+icc+JBoT6pOUljj1rITODfB6mDgnFtqZMrRBoQGac
	 IH0wOwMIYpkwgCt9Fl4c4ZVZ1E5CAGNWPFAgCSEPCvuIRyOzYAyE0AXUYM2jfXvZSzKya
	 p3ZqwVp6NbPJrU86Jw4Y9/EqF8oIGLb7GgteoMVsXXBTrFukGUCnePzLzm2RK+yQ098SR
	 Vb98LjXlA5mlSNNQwLCkJZO0ny75DGBauwxZ9fEku1SinQ3RKXg+aMaHEHlUm4vr9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Gjcwc7i5ePbsccZfMtp31CTiKpxQIqGtYWZlN1fk0I=;
	b=Oi9ECThqD7NRupYxc9eXBWFX+4XjnlZnl1EBHvcIY5NWMR2almAj4VrYrTrId7/W/M3g
	 QUsNal5bLWlFmuIIY1q5/TKVKqDhOZpwolU1lCd1V1nGDtoySfEd2SNKAYdycDQ846wbt
	 fLpYd/Q8ec9zZyOgUEkO8kfeONWmyRziZsJmekzjGaKijvgay/C0c6W2JqP1qHy9ViCCn
	 ywGDNz8l7Lj9TRXxpSK3ZMHXrw16PmF5EiLI214Zj95aEu0HaQ3sAr+EVR6j8ad/nkOFd
	 zOCHgd3Tx9DTrNfVfrvy00dU5qMzPojR0AsbP646BH4i/S3IBs07zglvwJzcNT8Iumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aahdv6me;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E875D606A327;
	Wed, 16 Dec 2026 15:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aahdv6me
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B3F1F00936;
	Wed, 16 Dec 2026 15:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436370;
	bh=2Gjcwc7i5ePbsccZfMtp31CTiKpxQIqGtYWZlN1fk0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aahdv6meBBBuphtijUtfS6VubjAHJDFHRK0gpZ0IvA+/3AYCCgSv/v5mBwwp42RL0
	 7zK7+2XK+pv5YKNBBOjp+fThrNpkcExKpVpG1bQZTbi/++4A2fsB36TEqS3LK9i/5L
	 ++wj1kUNVtXy2UjhNidsyKUxOTS4EWYjA1h++R0k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1033/1124] smb: client: fix shift of SID authority[0] in sid_to_key_str()
Date: Wed, 16 Dec 2026 15:52:54 +0100
Message-ID: <20261216145408.636514434@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

commit b2599ac91a8f489e7c65e3adf999d48cf060173b upstream.

sid_to_key_str() builds the description of the cifs.idmap key from a
SID. The identifier authority is a 48-bit big-endian number held in six
bytes, and the function assembles it by shifting authority[5]..[1] by 0,
8, 16, 24 and 32 bits. authority[0] is then shifted by 48 instead of 40,
which leaves bits 40-47 empty and puts the top byte in bits 48-55.

A SID whose first authority byte is not zero is therefore converted to
the wrong string, and the idmap upcall is asked to map a SID other than
the one the server sent.

The value can also need 14 hex digits, while SID_STRING_BASE_SIZE
reserves room for "-0x" plus 12. With a revision of two or three digits
the string no longer fits and sprintf() writes one or two bytes past
the size requested from kmalloc().

Shift authority[0] by 40 so that the authority is the 48-bit value the
comment and the buffer size expect.

Found by a static analysis tool.

Fixes: 193cdd8a2930 ("cifs: fix SID binary to string conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifsacl.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -148,7 +148,7 @@ sid_to_key_str(struct smb_sid *sidptr, u
 	id_auth_val |= (unsigned long long)sidptr->authority[3] << 16;
 	id_auth_val |= (unsigned long long)sidptr->authority[2] << 24;
 	id_auth_val |= (unsigned long long)sidptr->authority[1] << 32;
-	id_auth_val |= (unsigned long long)sidptr->authority[0] << 48;
+	id_auth_val |= (unsigned long long)sidptr->authority[0] << 40;
 
 	/*
 	 * MS-DTYP states that if the authority is >= 2^32, then it should be


