Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445672;
	b=Kn1dAw5RueF+fwXli7z18X/rRXOSUWXOjdlzAaSsUlB2fkBJ3urjg6hEGmrlI71sgGYo
	 WqdfViUKB3YFOqaHn0K1to7YR01Kz1yHxKGbmugHFHspFL3qGxSnEjN8+gLtofwu7aPPL
	 sweuquZ+xkRT5Dzf+0fsWHxnZRJU7I6l5xMOz9JddnJWzu6Zr6xuAEYrTCbP65HDuNgxk
	 IcZrcNzMDkOYMv1X92e6KyysXqP4tYEaQe+fuLZhWLous6Qu89r2RC0gOCv1nQ2pNJRzu
	 jfj1EYbyVh0nPLIpRGe0tyEtJVCX752ombYehMkDDXufzalZZgjGD0yIPtCnoPKGIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=reyLyeWod4ewryEYlq7P4HTzz0jO1t4v9gbcCoREmJk=;
	b=NiLu7e/cNGitxumbwrMy/IZ2S14hiwTHmYuDnU7WU16yLnOs2uRYAjMzr8HyPORXosHd
	 jBeShMXnG0tZWfT7wfCxH16qspuHRJMfQ4yprdYEOHApIjnROjwpqnxN3IO9HodFXsi3G
	 QsTBVGp91bu826BTFk29Ux92xJTdndaf0xuYEfrr595oXYA9LaaCVJdy7zlaGxttJo4GJ
	 lGNJAu55brwBoWOMycD5x+yOGW7LB30v6rf2evBUHA5mA3Gp1g5di31rJeVMwiPClHZMW
	 2/jEQlEWDkGX9VtrUq4vEBSTZpBttYOUb4kGn3nZNg+TZKEITlzK1fWA8QkQsOilg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FRWqndaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C02C606A31D;
	Wed, 16 Dec 2026 18:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FRWqndaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCA51F00936;
	Wed, 16 Dec 2026 18:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445671;
	bh=reyLyeWod4ewryEYlq7P4HTzz0jO1t4v9gbcCoREmJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRWqndaanTqElQ3FERR/M4rmsTbivjnir2tdlMMPicoN+n//5OyKuLZYItWFHCIwU
	 RAllxyHG/QPTz0uURwf78OpX+QxT7Uw7/XWCk8K8m4Zsyqy0GejE33cXLQpJYIKrtS
	 liOqyGoLw87kFgghu0DkwwuYK6hIf2GwM8z3LPfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.1 536/540] smb: client: fix shift of SID authority[0] in sid_to_key_str()
Date: Wed, 16 Dec 2026 15:53:13 +0100
Message-ID: <20261216145300.972138418@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -144,7 +144,7 @@ sid_to_key_str(struct cifs_sid *sidptr,
 	id_auth_val |= (unsigned long long)sidptr->authority[3] << 16;
 	id_auth_val |= (unsigned long long)sidptr->authority[2] << 24;
 	id_auth_val |= (unsigned long long)sidptr->authority[1] << 32;
-	id_auth_val |= (unsigned long long)sidptr->authority[0] << 48;
+	id_auth_val |= (unsigned long long)sidptr->authority[0] << 40;
 
 	/*
 	 * MS-DTYP states that if the authority is >= 2^32, then it should be


